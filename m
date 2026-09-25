From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: 0.10.1 -> 0.11.2
Date: Fri, 25 Sep 2026 19:01:36 +0000
Message-ID: <566927.patch.0fb04990a736@nixpkgs.nixlore.dev>
In-Reply-To: <566927@nixpkgs.nixlore.dev>
References: <566927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566927/commits/0fb04990a7366d0f3a8188d31444df64183333df
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/crmne/spotifast/releases/tag/v0.11.2

Drop the macOS PlistBuddy patch; upstream removed src/updates/macos.rs in v0.10.2.

Assisted-by: Cursor (Composer)
---
 pkgs/by-name/sp/spotifast/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index 54285134156c..4497ce7513fa 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -11,7 +11,6 @@
   nix-update-script,
   dbus,
   rcodesign,
-  re-plistbuddy,
   alsa-lib,
   libpulseaudio,
   libGL,
@@ -38,7 +37,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "spotifast";
-  version = "0.10.1";
+  version = "0.11.2";
 
   __structuredAttrs = true;
 
@@ -46,10 +45,10 @@ rustPlatform.buildRustPackage rec {
     owner = "crmne";
     repo = "spotifast";
     tag = "v${version}";
-    hash = "sha256-rLyzvv7eJSHbzJdwx0iuwk5MHXWHHneGTOkpUQwIGAg=";
+    hash = "sha256-4hseXK3dvXL6fBNDuQ2sq8wrtpRqSRZPErgCixPdt50=";
   };
 
-  cargoHash = "sha256-pwid4r8fy3t4g6CsAepkvT9KbExUxml6jj8c71Pv/wc=";
+  cargoHash = "sha256-giJlt4MNb0/zWV8Y319HYtZc+q/ADRBxbodt/2MKu/0=";
 
   # projectm-sys only searches lib, while CMake may otherwise install to lib64.
   postPatch = ''
@@ -57,12 +56,6 @@ rustPlatform.buildRustPackage rec {
       --replace-fail \
       '.define("BUILD_SHARED_LIBS", build_shared_libs)' \
       '.define("CMAKE_INSTALL_LIBDIR", "lib").define("BUILD_SHARED_LIBS", build_shared_libs)'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace src/updates/macos.rs \
-      --replace-fail \
-      'Command::new("/usr/libexec/PlistBuddy")' \
-      'Command::new("${lib.getExe' re-plistbuddy "PlistBuddy"}")'
   '';
 
   # The proxy test needs a valid CA bundle.
@@ -79,7 +72,6 @@ rustPlatform.buildRustPackage rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     rcodesign
     icnsify
-    re-plistbuddy
   ];
 
   nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ dbus ];
