From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: 1.0.4 -> 1.0.5
Date: Tue, 10 Nov 2026 21:13:19 +0000
Message-ID: <586409.patch.646e11cb6e5e@nixpkgs.nixlore.dev>
In-Reply-To: <586409@nixpkgs.nixlore.dev>
References: <586409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586409/commits/646e11cb6e5e9d470b9e79d3f00a133fee14b954
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rustfs/rustfs/releases/tag/1.0.5
---
 pkgs/by-name/ru/rustfs/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 95fe598a151e..0097b1e00de5 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -21,7 +21,7 @@ let
 
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
-    version = "0.1.37";
+    version = "0.1.41";
     __structuredAttrs = true;
     __darwinAllowLocalNetworking = true;
 
@@ -29,14 +29,14 @@ let
       owner = "rustfs";
       repo = "console";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-yLzKLlZ/OZYGfrCcz1RdcXHQSu9h4FTEtzCOsvquK2U=";
+      hash = "sha256-x42ATbrIhK2dV2vI80Uiao7PFnIBcDE5l3OgkJm/dq4=";
     };
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 4;
-      hash = "sha256-tWeemxHBvWEWKECIAYzlw0MaKpkjXTTodj9Rgf8U28s=";
+      hash = "sha256-TWEoCDz0XNCEIk7f27KHHjqFRsKthLbvcumhVVU2dIw=";
     };
 
     nativeBuildInputs = [
@@ -58,14 +58,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs";
-  version = "1.0.4";
+  version = "1.0.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = finalAttrs.version;
-    hash = "sha256-pgzDpqmGki/LC9w2m2VxOZD7RP0h/ZJ/bXVyIotAQhs=";
+    hash = "sha256-Id6rkdyFtiMj+0v7HJaT7ZXgzOhIOy0qnymXg6ZOyjo=";
   };
 
   postPatch = ''
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -rL ${finalAttrs.console} ./rustfs/static
   '';
 
-  cargoHash = "sha256-8CRM2FdAmpx6rL3FMMj1caSBaf+//lQu6uHxBa/DynU=";
+  cargoHash = "sha256-+K4mCUlor2vEYUupKI39gVNN5RI1zyOY+EeiESeYNqE=";
 
   nativeBuildInputs = [
     pkg-config
