From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] picolibc: depBuildBuild C compiler to handle tests native tests
Date: Tue, 30 Jun 2026 12:16:32 +0000
Message-ID: <537028.patch.67fb8868c4ef@nixpkgs.nixlore.dev>
In-Reply-To: <537028@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028/commits/67fb8868c4ef84980b01fb8fdf6e9912e898122c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picolibc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index f239707d3ede..062ddbbd8415 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -1,5 +1,6 @@
 {
   stdenvNoLibc,
+  buildPackages,
   fetchFromGitHub,
   lib,
   meson,
@@ -111,6 +112,10 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     hash = "sha256-djOZKkinsaaYD4tUEA6mKdo+5em0GP1/+rI0mIm7Vs8=";
   };
 
+  depsBuildBuild = lib.optionals canExecute [
+    buildPackages.stdenv.cc
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -187,6 +192,8 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals finalAttrs.finalPackage.doCheck [
     (mesonBool "tests" true)
+    (mesonBool "native-tests" canExecute)
+    (mesonBool "native-math-tests" canExecute)
     # Something is broken with this and I'm not sure what.
     (mesonOption "tests-cdefs" "false")
   ];
