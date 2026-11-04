From: =?utf-8?q?Nicolai_S=C3=B8borg?= <git@xn--sb-lka.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: 2.11.7 -> 2.11.9
Date: Wed, 04 Nov 2026 10:45:20 +0000
Message-ID: <583140.patch.cb1be6c16033@nixpkgs.nixlore.dev>
In-Reply-To: <583140@nixpkgs.nixlore.dev>
References: <583140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583140/commits/cb1be6c1603345ede6f54b116e435274b375c634
X-GitHub-Login: NicolaiSoeborg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests failing with current go (1.26), so upgrade to Go 1.27
https://github.com/caddyserver/caddy/issues/8196

Diff: https://github.com/caddyserver/caddy/compare/v2.11.7...v2.11.9

Changelog: https://github.com/caddyserver/caddy/releases/tag/v2.11.9
Assisted-by: Claude
---
 pkgs/by-name/ca/caddy/package.nix      | 10 +++++-----
 pkgs/by-name/ca/caddy/plugins.nix      |  4 ++--
 pkgs/by-name/ca/caddy/plugins.test.nix |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index a85c81b2cede..22d8e0827ac5 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildPackages,
   callPackage,
-  buildGoModule,
+  buildGoLatestModule,
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
@@ -13,9 +13,9 @@
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGoLatestModule (finalAttrs: {
   pname = "caddy";
-  version = "2.11.7";
+  version = "2.11.8";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ buildGoModule (finalAttrs: {
     repo = "caddy";
     tag = "v${finalAttrs.version}";
     # remember to update hashes for `dist` and `plugins` test!
-    hash = "sha256-6+USPwF6LzDWUjrNRL2ncxSz5KmqJM0L/6o03Lh8YD8=";
+    hash = "sha256-6xwOnB9NBgvhusYUGm5HXz7t+d2duF/Bzb6nY54AIBA=";
   };
 
-  vendorHash = "sha256-kJOl5h9gSfEK6ROT/MYOkBUr6MhiNBlbZVZPqwNpbBk=";
+  vendorHash = "sha256-0W8maqztlMNYSMNXivym57sj1B7XO+XZ6sz427spOLo=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
index 9813bd6b48e0..c5ea7246c213 100644
--- a/pkgs/by-name/ca/caddy/plugins.nix
+++ b/pkgs/by-name/ca/caddy/plugins.nix
@@ -2,7 +2,7 @@
 {
   lib,
   stdenv,
-  go,
+  go_latest,
   xcaddy,
   cacert,
   git,
@@ -61,7 +61,7 @@ caddy.overrideAttrs (
       version = finalAttrs.version;
 
       nativeBuildInputs = [
-        go
+        go_latest
         xcaddy
         cacert
         git
diff --git a/pkgs/by-name/ca/caddy/plugins.test.nix b/pkgs/by-name/ca/caddy/plugins.test.nix
index 70bb530a8480..3ee67c63d9da 100644
--- a/pkgs/by-name/ca/caddy/plugins.test.nix
+++ b/pkgs/by-name/ca/caddy/plugins.test.nix
@@ -14,7 +14,7 @@
 
         package = pkgs.caddy.withPlugins {
           plugins = [ "github.com/caddyserver/replace-response@v0.0.0-20250618171559-80962887e4c6" ];
-          hash = "sha256-RvnrhgktjwNkG/3/th2q/ec6g7fMfGn6qLlGcz2B4TI=";
+          hash = "sha256-Cus9EdyEgbeob5aVranHCl4fJ87c9q+4cVoE7w3g7wo=";
         };
 
         globalConfig = ''
