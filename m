From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libr3: add simple example as passthru test
Date: Mon, 14 Sep 2026 15:51:35 +0000
Message-ID: <563264.patch.03f11c15b473@nixpkgs.nixlore.dev>
In-Reply-To: <563264@nixpkgs.nixlore.dev>
References: <563264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563264/commits/03f11c15b473c78de7c44ba7c4d5786c8b0ac13b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libr3/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/li/libr3/package.nix b/pkgs/by-name/li/libr3/package.nix
index 84634b32c60d..a63b2a42329d 100644
--- a/pkgs/by-name/li/libr3/package.nix
+++ b/pkgs/by-name/li/libr3/package.nix
@@ -40,6 +40,20 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests.consumer = stdenv.mkDerivation (consumerAttrs: {
+    pname = "libr3-test";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${consumerAttrs.src.name}/examples";
+
+    buildInputs = [ finalAttrs.finalPackage ];
+    nativeBuildInputs = [ pkg-config ];
+
+    doCheck = true;
+
+    buildPhase = "cc simple.c -o test `pkg-config --cflags --libs r3`";
+    checkPhase = "./test";
+    installPhase = "mkdir -p $out/bin; mv test $out/bin/";
+  });
 
   meta = {
     description = "High-performance path dispatching library";
