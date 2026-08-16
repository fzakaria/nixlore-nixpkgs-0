From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-fire: fix version, modernize
Date: Sun, 16 Aug 2026 00:55:22 +0000
Message-ID: <553172.patch.548e6369d2de@nixpkgs.nixlore.dev>
In-Reply-To: <553172@nixpkgs.nixlore.dev>
References: <553172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553172/commits/548e6369d2dee8bdbd6f399478d3324a34ae7dea
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fire/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-fire/package.nix b/pkgs/by-name/gi/git-fire/package.nix
index 2966f9ca8d2d..3ffd2339d521 100644
--- a/pkgs/by-name/gi/git-fire/package.nix
+++ b/pkgs/by-name/gi/git-fire/package.nix
@@ -6,17 +6,22 @@
 
 stdenv.mkDerivation {
   pname = "git-fire";
-  version = "unstable-2017-08-27";
+  version = "0.2.3-unstable-2017-08-18";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "qw3rtman";
     repo = "git-fire";
     rev = "d72b68ed356f726c77c60294f9220275f16c9931";
-    sha256 = "1hdwkhyjjx31y0lpjkhbb4f5y9f7g70fnd4c2246cmk2rbsvj5b2";
+    hash = "sha256-YhW59cpiVmaIEIw068B5xyVfHFkLTnkp8GF0KT2cvME=";
   };
 
   installPhase = ''
+    runHook preInstall
     install -D -m755 $src/git-fire $out/bin/git-fire
+    runHook postInstall
   '';
 
   meta = {
