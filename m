From: =?utf-8?q?Christopher_M=C3=BChl?= <toki@toph.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] herdr-desktop: 0.1.13 -> 0.1.15
Date: Wed, 11 Nov 2026 08:07:47 +0000
Message-ID: <586601.patch.30de55a2f407@nixpkgs.nixlore.dev>
In-Reply-To: <586601@nixpkgs.nixlore.dev>
References: <586601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586601/commits/30de55a2f40778d788c4b8c4905624e2d601e890
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/herdrdev/herdr-app/blob/v0.1.15/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/he/herdr-desktop/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
index 8612408b48d1..7b5e75e793f1 100644
--- a/pkgs/by-name/he/herdr-desktop/package.nix
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -21,7 +21,6 @@
   makeFontsConf,
   dejavu_fonts,
   bash,
-  coreutils,
   curl,
   git,
   writableTmpDirAsHomeHook,
@@ -41,7 +40,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr-desktop";
-  version = "0.1.13";
+  version = "0.1.15";
 
   __structuredAttrs = true;
 
@@ -50,10 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "herdr-app";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-vM25epPf+4Y+gUj/2BTQ6fpOIBI7T5UddFdlMAr6X0o=";
+    hash = "sha256-CNktD+tQrMMN4vpzFPZkZWnwDalaTkUV0A2UiLVeO3E=";
   };
 
-  cargoHash = "sha256-7bz9iEMvf2o2I0SsnXaZ0135PlMm73DrJ9ZhSqAjcKY=";
+  cargoHash = "sha256-usCdairGam65XVKtb1jJpRC0tNXnoafAnMFQjPgvgqQ=";
 
   # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
   # Zig reads its root certificates from the system keychains, which the
@@ -105,11 +104,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '"xdg-open"' '"${lib.getExe' xdg-utils "xdg-open"}"'
       substituteInPlace vendor/gpui-pre-linux/src/linux/platform.rs \
         --replace-fail 'new_std_command("xdg-open")' 'new_std_command("${lib.getExe' xdg-utils "xdg-open"}")'
-
-      # Outside macOS this check only exists for a test, which calls
-      # /bin/test; the sandbox lacks it.
-      substituteInPlace src/core_bin.rs \
-        --replace-fail 'Command::new("/bin/test")' 'Command::new("${lib.getExe' coreutils "test"}")'
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # Ghostty's build calls these by absolute path, which the sandbox lacks.
