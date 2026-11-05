From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: 2.11.7 -> 2.11.9
Date: Thu, 05 Nov 2026 11:01:47 +0000
Message-ID: <583576.patch.5379068c6509@nixpkgs.nixlore.dev>
In-Reply-To: <583576@nixpkgs.nixlore.dev>
References: <583576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583576/commits/5379068c65097fca0e9e775d5a113e9ebd0bb267
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix      | 12 ++++++------
 pkgs/by-name/ca/caddy/plugins.nix      |  3 +--
 pkgs/by-name/ca/caddy/plugins.test.nix |  2 +-
 3 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index a85c81b2cede..5f39f47b8e02 100644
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
+  version = "2.11.9";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ buildGoModule (finalAttrs: {
     repo = "caddy";
     tag = "v${finalAttrs.version}";
     # remember to update hashes for `dist` and `plugins` test!
-    hash = "sha256-6+USPwF6LzDWUjrNRL2ncxSz5KmqJM0L/6o03Lh8YD8=";
+    hash = "sha256-K7irjePU998bcbKANXpTf0npirSh+tkc8D3x4JmRdbg=";
   };
 
-  vendorHash = "sha256-kJOl5h9gSfEK6ROT/MYOkBUr6MhiNBlbZVZPqwNpbBk=";
+  vendorHash = "sha256-qjLumZHCyoM+lNZtWOTmMlHN5zgB36fv9CkIq3ncMlM=";
 
   ldflags = [
     "-s"
@@ -90,7 +90,7 @@ buildGoModule (finalAttrs: {
       owner = "caddyserver";
       repo = "dist";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-KvdaqiX06I1ft+p67J1ISgP512SoZ4syDzfe888ZqGI=";
+      hash = "sha256-v9VaNgkWekTPI5nt04QoyZeJRRvymK2q0o3JxygC2JA=";
     };
 
     updateScript = nix-update-script {
diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
index 9813bd6b48e0..547cd3117507 100644
--- a/pkgs/by-name/ca/caddy/plugins.nix
+++ b/pkgs/by-name/ca/caddy/plugins.nix
@@ -2,7 +2,6 @@
 {
   lib,
   stdenv,
-  go,
   xcaddy,
   cacert,
   git,
@@ -61,7 +60,7 @@ caddy.overrideAttrs (
       version = finalAttrs.version;
 
       nativeBuildInputs = [
-        go
+        caddy.go
         xcaddy
         cacert
         git
diff --git a/pkgs/by-name/ca/caddy/plugins.test.nix b/pkgs/by-name/ca/caddy/plugins.test.nix
index 70bb530a8480..b254da4e500e 100644
--- a/pkgs/by-name/ca/caddy/plugins.test.nix
+++ b/pkgs/by-name/ca/caddy/plugins.test.nix
@@ -14,7 +14,7 @@
 
         package = pkgs.caddy.withPlugins {
           plugins = [ "github.com/caddyserver/replace-response@v0.0.0-20250618171559-80962887e4c6" ];
-          hash = "sha256-RvnrhgktjwNkG/3/th2q/ec6g7fMfGn6qLlGcz2B4TI=";
+          hash = "sha256-uE9GOKjEP/GNsJMpt32/GEGOo0GDZunCCy//3vf3RgI=";
         };
 
         globalConfig = ''
