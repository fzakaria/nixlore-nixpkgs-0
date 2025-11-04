From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libkiwix: 14.0.0 -> 14.1.0
Date: Tue, 04 Nov 2025 17:15:00 +0000
Message-ID: <458528.patch.530d9a87ee2c@nixpkgs.nixlore.dev>
In-Reply-To: <458528@nixpkgs.nixlore.dev>
References: <458528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458528/commits/530d9a87ee2c4f07e00aaa093991f3d4dd4ca70f
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kiwix/lib.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/kiwix/lib.nix b/pkgs/applications/misc/kiwix/lib.nix
index 93381ecce06b..24c1ccd06b7d 100644
--- a/pkgs/applications/misc/kiwix/lib.nix
+++ b/pkgs/applications/misc/kiwix/lib.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkiwix";
-  version = "14.0.0";
+  version = "14.1.0";
 
   src = fetchFromGitHub {
     owner = "kiwix";
     repo = "libkiwix";
     rev = finalAttrs.version;
-    hash = "sha256-QP23ZS0FJsMVtnWOofywaAPIU0GJ2L+hLP/x0LXMKiU=";
+    hash = "sha256-/JR8TQPFwJUsWDHq0gsTazdd933LQ9ciGKtb7mKAQb8=";
   };
 
   nativeBuildInputs = [
@@ -56,9 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs scripts
-    substituteInPlace meson.build \
-        --replace-fail "libicu_dep = dependency('icu-i18n', static:static_deps)" \
-                       "libicu_dep = [dependency('icu-i18n', static:static_deps), dependency('icu-uc', static:static_deps)]"
+    # These tests use network access and cannot be run
+    substituteInPlace test/meson.build \
+        --replace-fail "'server'," "" \
+        --replace-fail "'library_server'," "" \
+        --replace-fail "'server_search'" ""
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -68,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://kiwix.org";
     changelog = "https://github.com/kiwix/libkiwix/releases/tag/${finalAttrs.version}";
     license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = with maintainers; [ colinsane ];
   };
 })
