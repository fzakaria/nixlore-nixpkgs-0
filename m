From: "Paul Grayson" <pdg@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] js8call: replace with js8call-improved at 2.5.2
Date: Thu, 12 Feb 2026 08:03:22 +0000
Message-ID: <489709.patch.81d46aca253b@nixpkgs.nixlore.dev>
In-Reply-To: <489709@nixpkgs.nixlore.dev>
References: <489709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489709/commits/81d46aca253bc3026f081a3efef5b2c5a32b5d30
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a fork of js8call which is being more actively
maintained. The original js8call package no longer works under nixos
25.11: https://github.com/NixOS/nixpkgs/issues/486598

(cherry picked from commit 389fddabdd6291096e9c7bec660cb68fc31c6502)
---
 pkgs/by-name/js/js8call/package.nix | 41 +++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix
index fc7fa9564e32..3b547b54b4e7 100644
--- a/pkgs/by-name/js/js8call/package.nix
+++ b/pkgs/by-name/js/js8call/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "js8call";
-  version = "2.3.1";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
-    owner = "js8call";
-    repo = "js8call";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-rYXjcmQRRfizJVriZo9yX8x2yYfWpL94Cprx9eFC3ss=";
+    owner = "JS8Call-improved";
+    repo = "JS8Call-improved";
+    tag = "release/${finalAttrs.version}";
+    hash = "sha256-dpPh3+s29ksdVGc1I5JOJrqzS51Bda8afgU5RrO6B3w=";
   };
 
   nativeBuildInputs = [
@@ -40,11 +40,23 @@ stdenv.mkDerivation (finalAttrs: {
     boost
   ];
 
-  prePatch = ''
-    substituteInPlace CMakeLists.txt \
-        --replace "/usr/share/applications" "$out/share/applications" \
-        --replace "/usr/share/pixmaps" "$out/share/icons/hicolor/128x128/apps" \
-        --replace "/usr/bin/" "$out/bin"
+  # The "install" target is apparently no longer supported so we have
+  # to copy the built assets explicitly.
+  # https://github.com/JS8Call-improved/JS8Call-improved/issues/115
+  installPhase = ''
+    mkdir -p $out/bin $out/share/doc/js8call $out/share/icons/hicolor/128x128/apps $out/share/applications
+    cp JS8Call $out/bin/js8call
+    cp ../LICENSE ../README.md $out/share/doc/js8call
+    cp ../artwork/js8call_icon.png $out/share/icons/hicolor/128x128/apps
+    cp ../JS8Call.desktop $out/share/applications
+    runHook postInstall
+  '';
+
+  # We renamed the executable to lowercase for consistency with older
+  # versions and Linux more generally. Fix up the desktop file here:
+  postInstall = ''
+    substituteInPlace $out/share/applications/JS8Call.desktop \
+      --replace-fail "Exec=JS8Call" "Exec=js8call"
   '';
 
   meta = {
@@ -52,12 +64,19 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       JS8Call is software using the JS8 Digital Mode providing weak signal
       keyboard to keyboard messaging to Amateur Radio Operators.
+
+      JS8Call-Improved is a community-driven evolution of JS8Call,
+      bringing modern features, active development, and long-term
+      support to HF digital communication. It’s fully compatible with
+      existing JS8Call versions while adding new capabilities and
+      refinements.
     '';
-    homepage = "http://js8call.com/";
+    homepage = "https://js8call-improved.com/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       sarcasticadmin
+      pdg137
     ];
   };
 })
