From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ekam: fix version, modernize
Date: Thu, 30 Jul 2026 00:04:24 +0000
Message-ID: <547251.patch.18d416327310@nixpkgs.nixlore.dev>
In-Reply-To: <547251@nixpkgs.nixlore.dev>
References: <547251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547251/commits/18d41632731088e0c44947af1c00a8fb6e6e9a0e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ek/ekam/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ek/ekam/package.nix b/pkgs/by-name/ek/ekam/package.nix
index 95cfb71c66eb..0eee91e19e7f 100644
--- a/pkgs/by-name/ek/ekam/package.nix
+++ b/pkgs/by-name/ek/ekam/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ekam";
-  version = "unstable-2021-09-18";
+  version = "0-unstable-2021-09-18";
 
   src = fetchFromGitHub {
     owner = "capnproto";
     repo = "ekam";
     rev = "77c338f8bd8f4a2ce1e6199b2a52363f1fccf388";
-    sha256 = "0q4bizlb1ykzdp4ca0kld6xm5ml9q866xrj3ijffcnyiyqr51qr8";
+    hash = "sha256-KONQMvbRW+acjEPmbgzCidZSu2l0AsXIbX/6sOiPi2A=";
   };
 
   # The capnproto *source* is required to build ekam.
@@ -50,18 +50,17 @@ stdenv.mkDerivation {
     unset NIX_ENFORCE_PURITY
   '';
 
-  makeFlags = [
-    "PARALLEL=$(NIX_BUILD_CORES)"
-  ];
+  enableParallelBuilding = true;
+
+  postBuild = ''
+    rm bin/{capnp*,ekam-bootstrap}
+  '';
 
   installPhase = ''
+    runHook preInstall
     mkdir $out
     cp -r bin $out
-
-    # Remove capnproto tools; there's a separate nix package for that.
-    rm $out/bin/capnp*
-    # Don't distribute ekam-bootstrap, which is not needed outside this build.
-    rm $out/bin/ekam-bootstrap
+    runHook postInstall
   '';
 
   meta = {
