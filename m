From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icm: 0.10.63 -> 0.11.5
Date: Wed, 18 Nov 2026 17:10:35 +0000
Message-ID: <590002.patch.e66eb08c7acb@nixpkgs.nixlore.dev>
In-Reply-To: <590002@nixpkgs.nixlore.dev>
References: <590002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590002/commits/e66eb08c7acbb98ba501717c2fe2de16e09fe09e
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set ORT_PREFER_DYNAMIC_LINK: ort-sys 2.0.0-rc.13 tries to link ONNX Runtime statically when ORT_LIB_LOCATION is set, and fails because onnxruntime ships only the shared library.

Assisted-by: Claude Code
---
 pkgs/by-name/ic/icm/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icm/package.nix b/pkgs/by-name/ic/icm/package.nix
index 43335de93ce6..46928e98fc39 100644
--- a/pkgs/by-name/ic/icm/package.nix
+++ b/pkgs/by-name/ic/icm/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "icm";
-  version = "0.10.63";
+  version = "0.11.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rtk-ai";
     repo = "icm";
     tag = "icm-v${finalAttrs.version}";
-    hash = "sha256-gj0zqfJWrn9LyYTSi2IdIP01yDs6aQvlsFUZQ9pBokI=";
+    hash = "sha256-u8EQraSq3U3jL3W2LEJwpucXphoPSSgJBGnhAu+HZJU=";
   };
 
-  cargoHash = "sha256-f+j9SmxI046GFscyBwuZxwMZOtUk3cTePlCI6QIa+xw=";
+  cargoHash = "sha256-Vu/I7z/sD0nE6qjyKFsUz9swa8N4w+TY6dtU342pnQQ=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -55,6 +55,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Use system OpenSSL instead of vendoring it
     OPENSSL_NO_VENDOR = "1";
     ORT_LIB_LOCATION = "${lib.getLib onnxruntime}/lib";
+    # ort-sys 2.0.0-rc.13 links statically unless told otherwise
+    ORT_PREFER_DYNAMIC_LINK = "1";
   };
 
   nativeInstallCheckInputs = [
