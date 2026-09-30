From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: 1.27.3 -> 28.0.0
Date: Wed, 30 Sep 2026 17:23:51 +0000
Message-ID: <568740.patch.a1c4e15db039@nixpkgs.nixlore.dev>
In-Reply-To: <568740@nixpkgs.nixlore.dev>
References: <568740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568740/commits/a1c4e15db03922ca60e2c3a58a84c33eacb7a878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/go-gitea/gitea/releases/tag/v28.0.0
Diff: https://github.com/go-gitea/gitea/compare/v1.27.3...v28.0.0
---
 .../manual/release-notes/rl-2611.section.md   | 11 +++++
 nixos/modules/services/misc/gitea.nix         | 41 +++++++++++--------
 nixos/tests/gitea-actions-runner.nix          |  1 +
 nixos/tests/gitea.nix                         |  1 +
 pkgs/by-name/gi/gitea/package.nix             | 40 +++++++-----------
 pkgs/by-name/gi/gitea/static-root-path.patch  | 13 ------
 6 files changed, 50 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gitea/static-root-path.patch

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 26a2ab83da50..ece746881c80 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -214,6 +214,17 @@
 
 - A number of options for `services.llama-cpp` have been removed in favor of the structured [](#opt-services.llama-cpp.settings) option, attributes from which are used as arguments to `llama-server` executable, you can see all available options by running `llama-server --help`. Configuring model presets using Nix attribute set via `services.llama-cpp.modelsPreset` is no longer supported, please use `services.llama-cpp.settings.models-preset` with a path to an INI file containing desired options.
 
+- `gitea` has been updated to major version 28.0.0. The full changelog can be found at <https://blog.gitea.com/release-of-28.0.0/> and the most important breaking changes are:
+
+  - The `services.gitea.settings.server.DOMAIN` option has been removed upstream.
+    `services.gitea.settings.server.ROOT_URL` must now be set.
+
+  - Upstream disabled self-registration by default.
+    To allow users to register by themselves, `services.gitea.settings.service.DISABLE_REGISTRATION = false` must be set.
+
+  - Completed Actions runs are now deleted per default after 400 days.
+    `services.gitea.settings.actions.RUN_RETENTION_DAYS` can be set to customize this.
+
 - `ensure-printers.service` has been replaced with an `ExecStartPost` hook in `cups.service`. If you have made any manual modifications to this unit, you should move the modifications to `cups.service` instead.
 
 - The `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable is no longer used in the `xdg-desktop-portal` package and is therefore no longer set in `xdg.portal` module.
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 6c334776462a..3fa09deafe54 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -42,10 +42,6 @@ in
       [ "services" "gitea" "disableRegistration" ]
       [ "services" "gitea" "settings" "service" "DISABLE_REGISTRATION" ]
     )
-    (mkRenamedOptionModule
-      [ "services" "gitea" "domain" ]
-      [ "services" "gitea" "settings" "server" "DOMAIN" ]
-    )
     (mkRenamedOptionModule
       [ "services" "gitea" "httpAddress" ]
       [ "services" "gitea" "settings" "server" "HTTP_ADDR" ]
@@ -510,16 +506,9 @@ in
                   description = "Listen port. Ignored when using a unix socket.";
                 };
 
-                DOMAIN = mkOption {
-                  type = types.str;
-                  default = "localhost";
-                  description = "Domain name of your server.";
-                };
-
                 ROOT_URL = mkOption {
-                  type = types.str;
-                  default = "http://${cfg.settings.server.DOMAIN}:${toString cfg.settings.server.HTTP_PORT}/";
-                  defaultText = literalExpression ''"http://''${config.services.gitea.settings.server.DOMAIN}:''${toString config.services.gitea.settings.server.HTTP_PORT}/"'';
+                  type = types.nullOr types.str;
+                  default = null;
                   description = "Full public URL of gitea server.";
                 };
 
@@ -550,13 +539,15 @@ in
               };
 
               service = {
-                DISABLE_REGISTRATION = mkEnableOption "the registration lock" // {
+                DISABLE_REGISTRATION = mkOption {
+                  type = types.bool;
+                  default = true;
                   description = ''
-                    By default any user can create an account on this `gitea` instance.
-                    This can be disabled by using this option.
+                    By default registration is disabled. It can be enabled by setting this option to `false`.
 
-                    *Note:* please keep in mind that this should be added after the initial
-                    deploy as the first registered user will be the administrator.
+                    ::: {.note}
+                    This option is required to be set to `false` for the initial installation and the first registered user will be admin.
+                    :::
                   '';
                 };
               };
@@ -586,6 +577,20 @@ in
 
   config = mkIf cfg.enable {
     assertions = [
+      {
+        assertion = cfg.settings.server.ROOT_URL != null;
+        message = ''
+          services.gitea.settings.server.ROOT_URL must be set to the full public URL of the gitea server (e.g. "http://gitea.example.com/").
+        '';
+      }
+      {
+        # I wanted to use mkRemovedOptionModule for this, but I could not get it to work.
+        assertion = !(cfg.settings ? server) || !(cfg.settings.server ? DOMAIN);
+        message = ''
+          `services.gitea.settings.server.DOMAIN` was removed upstream and replaced by `services.gitea.settings.server.ROOT_URL`.
+          Remove the DOMAIN setting and set ROOT_URL to the full public URL (e.g. "http://gitea.example.com/").
+        '';
+      }
       {
         assertion = cfg.database.createDatabase -> useSqlite || cfg.database.user == cfg.user;
         message = "services.gitea.database.user must match services.gitea.user if the database is to be automatically provisioned";
diff --git a/nixos/tests/gitea-actions-runner.nix b/nixos/tests/gitea-actions-runner.nix
index f83c63e6f5c2..de4f067196e0 100644
--- a/nixos/tests/gitea-actions-runner.nix
+++ b/nixos/tests/gitea-actions-runner.nix
@@ -13,6 +13,7 @@
         database.type = "sqlite3";
         settings = {
           actions.ENABLED = true;
+          server.ROOT_URL = "http://localhost:3000/";
           service.DISABLE_REGISTRATION = true;
         };
       };
diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index a8a223fa1eca..3d2620023890 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -56,6 +56,7 @@ let
                   "repository.signing".SIGNING_KEY = signingPrivateKeyId;
                   actions.ENABLED = true;
                   metrics.ENABLED = true;
+                  server.ROOT_URL = "http://localhost:3000/";
                   service.DISABLE_REGISTRATION = true;
                 };
               };
diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index e50f45d462bf..5d2e4580fc87 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   makeWrapper,
   git,
@@ -30,7 +30,7 @@ let
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 4;
-      hash = "sha256-rduD3GqgdUlF95HTnKe8smToyHop4RrO6QDTRzh2RCk=";
+      hash = "sha256-Q8PJfQ5RPKM1upeujKLd5msANQRj+Fjwz/Q+lqov0yI=";
     };
 
     nativeBuildInputs = [
@@ -51,42 +51,30 @@ let
     '';
   });
 in
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "gitea";
-  version = "1.27.3";
+  version = "28.0.0";
+
+  outputs = [
+    "out"
+    "data"
+  ];
 
   src = fetchFromGitHub {
     owner = "go-gitea";
     repo = "gitea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-91hF7VpMDHyBj1dBlsVC/b3IhNAnUwK/qhZb77GPEnc=";
+    hash = "sha256-JJ6AZQWveVmYOnK/wrvcgbFvkKu4Y/0G9llMLZUOkyM=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-YRBMGWKIZgMxOXaXG2bIBj1XzkhSwiMyfRy+yQGw+Bo=";
-
-  outputs = [
-    "out"
-    "data"
-  ];
-
-  patches = [ ./static-root-path.patch ];
-
-  # go-modules derivation doesn't provide $data
-  # so we need to wait until it is built, and then
-  # at that time we can then apply the substituteInPlace
-  overrideModAttrs = _: {
-    postPatch = ''
-      substituteInPlace go.mod \
-        --replace-fail "go 1.26.4" "go 1.26.0"
-    '';
-  };
+  vendorHash = "sha256-m2lkBKsJeJ+SRP7mKDu+uVfaM3yEOpJIyW6xqfaII7A=";
 
   postPatch = ''
-    substituteInPlace modules/setting/server.go --subst-var data
-    substituteInPlace go.mod \
-      --replace-fail "go 1.26.4" "go 1.26.0"
+    substituteInPlace modules/setting/server.go \
+      --replace-fail '"gitea.dev/modules/util"' "" \
+      --replace-fail "StaticRootPath = util.IfZero(StaticRootPath, AppWorkPath)" "StaticRootPath = \"$data\""
   '';
 
   subPackages = [ "." ];
diff --git a/pkgs/by-name/gi/gitea/static-root-path.patch b/pkgs/by-name/gi/gitea/static-root-path.patch
deleted file mode 100644
index db2857cfe5ea..000000000000
--- a/pkgs/by-name/gi/gitea/static-root-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/modules/setting/server.go b/modules/setting/server.go
-index 38e166e02a..bbe9af4718 100644
---- a/modules/setting/server.go
-+++ b/modules/setting/server.go
-@@ -351,7 +351,7 @@ func loadServerFrom(rootCfg ConfigProvider) {
- 	RedirectorUseProxyProtocol = sec.Key("REDIRECTOR_USE_PROXY_PROTOCOL").MustBool(UseProxyProtocol)
- 	OfflineMode = sec.Key("OFFLINE_MODE").MustBool(true)
- 	if len(StaticRootPath) == 0 {
--		StaticRootPath = AppWorkPath
-+		StaticRootPath = "@data@"
- 	}
- 	StaticRootPath = sec.Key("STATIC_ROOT_PATH").MustString(StaticRootPath)
- 	StaticCacheTime = sec.Key("STATIC_CACHE_TIME").MustDuration(6 * time.Hour)
