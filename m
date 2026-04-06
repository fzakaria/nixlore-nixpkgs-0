From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustpython: 0.4.0 -> 0.5.0
Date: Mon, 06 Apr 2026 12:55:25 +0000
Message-ID: <507262.patch.ccbaaa515544@nixpkgs.nixlore.dev>
In-Reply-To: <507262@nixpkgs.nixlore.dev>
References: <507262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507262/commits/ccbaaa51554402904805b356343ba778200a2cc9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustpython/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustpython/package.nix b/pkgs/by-name/ru/rustpython/package.nix
index 28df26c24f0c..3dcb619cb475 100644
--- a/pkgs/by-name/ru/rustpython/package.nix
+++ b/pkgs/by-name/ru/rustpython/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  libffi,
   rustPlatform,
   fetchFromGitHub,
   python3,
@@ -9,20 +10,22 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustpython";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "RustPython";
     repo = "RustPython";
     tag = finalAttrs.version;
-    hash = "sha256-BYYqvPJu/eFJ9lt07A0p7pd8pGFccUe/okFqGEObhY4=";
+    hash = "sha256-rjDJXXR1ByFubZtzy70DZKur6nqVmufd3TqwxN1s9kE=";
   };
 
-  cargoHash = "sha256-LuxET01n5drYmPXXhCl0Cs9yoCQKwWah8FWfmKmLdsg=";
+  cargoHash = "sha256-I+yeaMN5wxt+l4I8qUPq2fk+OER8/QxeHAKtvvYIV9Y=";
 
   # freeze the stdlib into the rustpython binary
   cargoBuildFlags = [ "--features=freeze-stdlib" ];
 
+  buildInputs = [ libffi ];
+
   nativeCheckInputs = [ python3 ];
 
   nativeInstallCheckInputs = [
