From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roundcube: extra plugins aren't integrated properly
Date: Sun, 21 Dec 2025 13:48:25 +0000
Message-ID: <468713.c3678810910@nixpkgs.nixlore.dev>
In-Reply-To: <468713@nixpkgs.nixlore.dev>
References: <468713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468713#issuecomment-3678810910
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, please do not use quotes for pasting code, but markdown fences (i.e. three backticks). This is hardly readable without the correct indentation.

While using `public_html` is the better choice, this appears to not be supported by the module. At least, the reverse proxy is configured to return 404 on stuff that's not supposed to be public.

I tried to mess around with the package for a moment to solve the problem and that's how far I got:

```diff
diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index 6e1b83f8d1d3..a3a6f41c0a8d 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -179,7 +179,7 @@ in
         ${cfg.hostName} = {
           forceSSL = lib.mkDefault true;
           enableACME = lib.mkDefault true;
-          root = cfg.package;
+          root = "${cfg.package}/public_html";
           locations."/" = {
             index = "index.php";
             priority = 1100;
diff --git a/pkgs/servers/roundcube/default.nix b/pkgs/servers/roundcube/default.nix
index 7dcc33c8d2ec..5b17071b2dcb 100644
--- a/pkgs/servers/roundcube/default.nix
+++ b/pkgs/servers/roundcube/default.nix
@@ -6,6 +6,7 @@
   roundcube,
   roundcubePlugins,
   nixosTests,
+  runCommand,
 }:
 
 stdenv.mkDerivation rec {
@@ -37,7 +38,15 @@ stdenv.mkDerivation rec {
     f:
     buildEnv {
       name = "${roundcube.name}-with-plugins";
-      paths = (f roundcubePlugins) ++ [ roundcube ];
+      paths = (f roundcubePlugins) ++ [
+        roundcube
+        (runCommand "roundcube-public-html" { } "mkdir -p $out/public_html")
+      ];
+      postBuild = ''
+        rm $out{,/public_html}/index.php
+        cp -v ${roundcube}/public_html/index.php $out/public_html/index.php
+        cp -v ${roundcube}/index.php $out/index.php
+      '';
     };
 
   passthru.tests = { inherit (nixosTests) roundcube; };
```

According to `strace`, this does include the correct root index.php:

```
openat(AT_FDCWD, "/nix/store/2k4s5a9dgns997j32kv2pl8mgwnkpsjd-roundcube-1.6.12-with-plugins/public_html/index.php", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/2k4s5a9dgns997j32kv2pl8mgwnkpsjd-roundcube-1.6.12-with-plugins/index.php", O_RDONLY) = 4
openat(AT_FDCWD, "/nix/store/40c2w09lwq2k89k7dr7jpib7gw950ipg-roundcube-1.6.12/program/include/iniset.php", O_RDONLY) = 4
[...]
openat(AT_FDCWD, "/nix/store/2k4s5a9dgns997j32kv2pl8mgwnkpsjd-roundcube-1.6.12-with-plugins/plugins/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
openat(AT_FDCWD, "/nix/store/g7zvbjrgwpf3rhj0d3b0asnrjmzlq2ig-roundcube-plugin-persistent_login-5.3.0/plugins/persistent_login/persistent_login.php", O_RDONLY) = 7
```

However, it still doesn't find plugins with this change in the browser and I don't really understand why.

Feel free to investigate further, this is definitely a bug.
