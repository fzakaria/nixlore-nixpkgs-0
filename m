From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] espeak-ng: build with ucd support
Date: Wed, 03 Sep 2025 03:25:07 +0000
Message-ID: <439761.patch.3ec2ba5c2461@nixpkgs.nixlore.dev>
In-Reply-To: <439761@nixpkgs.nixlore.dev>
References: <439761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439761/commits/3ec2ba5c24615c6f26537b712980a197a8116fb5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak-ng/default.nix | 34 ++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index e123e5cbc229..2025c8ce5ced 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -26,8 +26,36 @@
   sonic,
   sonicSupport ? true,
   speechPlayerSupport ? true,
+  ucdSupport ? false,
 }:
 
+let
+  version = "1.52.0";
+
+  src = fetchFromGitHub {
+    owner = "espeak-ng";
+    repo = "espeak-ng";
+    tag = version;
+    hash = "sha256-mmh5QPSVD5YQ0j16R+bEL5vcyWLtTNOJ/irBNzWY3ro=";
+  };
+
+  ucd-tools = stdenv.mkDerivation {
+    pname = "ucd-tools";
+    inherit version src;
+
+    sourceRoot = "${src.name}/src/ucd-tools";
+
+    nativeBuildInputs = [ cmake ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir $out
+      cp -v libucd.a $out/
+      runHook postInstall
+    '';
+  };
+in
+
 stdenv.mkDerivation rec {
   pname = "espeak-ng";
   version = "1.52.0";
@@ -50,6 +78,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = lib.optionalString ucdSupport ''
+    ln -s ${ucd-tools}/libucd.a src/ucd-tools/libucd.a
+  '';
+
   nativeBuildInputs = [
     autoconf
     automake
@@ -83,7 +115,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    inherit mbrolaSupport;
+    inherit mbrolaSupport ucd-tools;
   };
 
   meta = {
