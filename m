From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freqtweak: fix version, modernize
Date: Sat, 15 Aug 2026 21:52:51 +0000
Message-ID: <553131.patch.1e7fa18cae28@nixpkgs.nixlore.dev>
In-Reply-To: <553131@nixpkgs.nixlore.dev>
References: <553131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553131/commits/1e7fa18cae28112eba75ad774b2e9d99abbdcc3c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freqtweak/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fr/freqtweak/package.nix b/pkgs/by-name/fr/freqtweak/package.nix
index 7e28bd00420a..82565ad4ebaa 100644
--- a/pkgs/by-name/fr/freqtweak/package.nix
+++ b/pkgs/by-name/fr/freqtweak/package.nix
@@ -2,8 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoconf,
-  automake,
+  autoreconfHook,
   pkg-config,
   fftwFloat,
   libjack2,
@@ -15,18 +14,19 @@
 
 stdenv.mkDerivation {
   pname = "freqtweak";
-  version = "unstable-2019-08-03";
+  version = "0.6.1-unstable-2019-08-03";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "essej";
     repo = "freqtweak";
     rev = "d4205337558d36657a4ee6b3afb29358aa18c0fd";
-    sha256 = "10cq27mdgrrc54a40al9ahi0wqd0p2c1wxbdg518q8pzfxaxs5fi";
+    hash = "sha256-0RXdVXf/IoxCeW11Hpi4oGEOIlSJKkAUKSzn1+oRmIE=";
   };
 
   nativeBuildInputs = [
-    autoconf
-    automake
+    autoreconfHook
     pkg-config
   ];
   buildInputs = [
@@ -37,10 +37,6 @@ stdenv.mkDerivation {
     wxwidgets_3_2
   ];
 
-  preConfigure = ''
-    sh autogen.sh
-  '';
-
   enableParallelBuilding = true;
 
   meta = {
