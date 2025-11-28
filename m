From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] imv: 5.0.0 -> 5.0.1
Date: Fri, 28 Nov 2025 04:59:51 +0000
Message-ID: <465831.patch.40e4977bf54e@nixpkgs.nixlore.dev>
In-Reply-To: <465831@nixpkgs.nixlore.dev>
References: <465831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465831/commits/40e4977bf54ede6c393bbd619aaeeb9b4a31aaa2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 0f68e62057b8c60c809a3a23e5717f9e825d3e42)
---
 pkgs/by-name/im/imv/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index 578f9b074d49..d1df7127c998 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -9,6 +9,7 @@
   meson,
   ninja,
   pkg-config,
+  tinyxxd,
   icu,
   pango,
   inih,
@@ -18,6 +19,7 @@
   libGLU,
   wayland,
   wayland-protocols,
+  wayland-scanner,
   withBackends ? [
     "farbfeld"
     "libjxl"
@@ -41,7 +43,6 @@
   libnsbmp,
   libwebp,
   qoi,
-  wayland-scanner,
 }:
 
 let
@@ -89,7 +90,7 @@ assert builtins.all (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imv";
-  version = "5.0.0";
+  version = "5.0.1";
   outputs = [
     "out"
     "man"
@@ -99,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~exec64";
     repo = "imv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sOlWSv1GqdYzooTvcJjXxJI3pwWWJnlUpbGZgUAFYm0=";
+    hash = "sha256-2JTs/hj6t9wEZKoUpcLDFulbdU/grDlQkuEAE7uayDs=";
   };
 
   mesonFlags = [
@@ -130,16 +131,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ windowSystems."${withWindowSystem}"
   ++ map (b: backends."${b}") withBackends;
 
-  postFixup = lib.optionalString (withWindowSystem == "all") ''
-    # The `bin/imv` script assumes imv-wayland or imv-x11 in PATH,
-    # so we have to fix those to the binaries we installed into the /nix/store
-
-    substituteInPlace "$out/bin/imv" \
-      --replace-fail "imv-wayland" "$out/bin/imv-wayland" \
-      --replace-fail "imv-x11" "$out/bin/imv-x11"
-  '';
-
   doCheck = true;
+  nativeCheckInputs = [
+    tinyxxd
+  ];
 
   meta = {
     description = "Command line image viewer for tiling window managers";
