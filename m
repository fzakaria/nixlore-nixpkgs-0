From: "berquist" <berquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suwayomi-server: 2.1.1867 -> 2.3.2243
Date: Sat, 15 Aug 2026 17:37:40 +0000
Message-ID: <539813.r4944356413@nixpkgs.nixlore.dev>
In-Reply-To: <539813@nixpkgs.nixlore.dev>
References: <539813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539813#pullrequestreview-4944356413
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This can't go in as-is; there are a few problems.

1. There is something in 2.3 where the server will try to write out the config file after a migration applied when upgrading from 2.1/2.2.  I didn't test this if this is necessary with a fresh 2.3 install.  (This patch is actually for when applying 2.3.2243 _after_ https://github.com/NixOS/nixpkgs/pull/404187.  I don't know what will happen to writing the config when going straight to this version.)

```diff
diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
index fbecc6158d09..6edd0e239942 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.nix
+++ b/nixos/modules/services/web-apps/suwayomi-server.nix
@@ -257,8 +257,8 @@ in
       };

       preStart = ''
-        [[ -f ${serverConf} ]] && rm ${serverConf}
-        ln -sf ${configFile} ${serverConf}
+        rm -f ${serverConf}
+        install -m 0644 ${configFile} ${serverConf}
       '';

       script =
@@ -285,7 +285,6 @@ in
         CapabilityBoundingSet = "";
         SystemCallFilter = [ "@system-service" ];

-        ReadOnlyPaths = [ configFile ];
         ReadWritePaths = [ cfg.dataDir ];
         NoNewPrivileges = true;
         ProtectClock = true;
diff --git a/nixos/tests/suwayomi-server.nix b/nixos/tests/suwayomi-server.nix
index 5595e68f1735..2278d954bcd1 100644
--- a/nixos/tests/suwayomi-server.nix
+++ b/nixos/tests/suwayomi-server.nix
@@ -31,6 +31,12 @@ in
         # won't get extracted and served until it
         # failed to download 3 times.
         machine.wait_until_succeeds("curl --fail http://127.0.0.1:1234/", 15)
+
+        # The server rewrites server.conf on startup when it migrates settings,
+        # so it has to be a writable file rather than a link into the store.
+        machine.succeed("test -f /var/lib/suwayomi-server/server.conf")
+        machine.succeed("test ! -L /var/lib/suwayomi-server/server.conf")
+        machine.succeed("test -w /var/lib/suwayomi-server/server.conf")
       '';
     }
   );
```

2. The reworking of how extensions are read hasn't been reflected in the module.  There is a migration that's supposed to handle this, so that you can temporarily avoid the need to rename `extensionRepos` to `extensionStores`, but the migration isn't working properly (https://github.com/Suwayomi/Suwayomi-Server/pull/2284) and I was seeing an empty list.  That can be avoided by just forcing the config option rename now.

```diff
diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
index fbecc6158d09..3c17ba04b2dd 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.nix
+++ b/nixos/modules/services/web-apps/suwayomi-server.nix
@@ -103,6 +103,7 @@ in
           imports = [
             (lib.mkRenamedOptionModule [ "server" "basicAuthUsername" ] [ "server" "authUsername" ])
             (lib.mkRenamedOptionModule [ "server" "basicAuthPasswordFile" ] [ "server" "authPasswordFile" ])
+            (lib.mkRenamedOptionModule [ "server" "extensionRepos" ] [ "server" "extensionStores" ])
           ];

           freeformType = format.type;
@@ -166,14 +167,15 @@ in
               '';
             };

-            extensionRepos = mkOption {
+            extensionStores = mkOption {
               type = types.listOf types.str;
               default = [ ];
               example = [
-                "https://raw.githubusercontent.com/MY_ACCOUNT/MY_REPO/repo/index.min.json"
+                "https://github.com/MY_ACCOUNT/MY_REPO/raw/repo/index.pb"
               ];
               description = ''
-                URL of repositories from which the extensions can be installed.
+                URLs of the extension store indexes from which extensions can be
+                installed.
               '';
             };

```

3. There is now some automatic downloading of libraries that won't work without nix-ld magic.  Apparently the WebView is necessary for some sources (Cubari?) but fixing this properly is a bigger task.

```diff
diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
index fbecc6158d09..50e965874996 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.nix
+++ b/nixos/modules/services/web-apps/suwayomi-server.nix
@@ -177,6 +177,19 @@ in
               '';
             };

+            kcefEnabled = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Whether to enable the WebView via CEF (Chromium Embedded
+                Framework).
+
+                Upstream defaults this to true, which makes the server download
+                a JCEF build at runtime. That binary is not patched for NixOS
+                and cannot link, so it is disabled here.
+              '';
+            };
+
             localSourcePath = mkOption {
               type = types.path;
               default = cfg.dataDir;
```
