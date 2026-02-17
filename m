From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aligator: 0.16.0 -> 0.18.0
Date: Tue, 17 Feb 2026 20:34:19 +0000
Message-ID: <491488.patch.6e418aa53dc4@nixpkgs.nixlore.dev>
In-Reply-To: <491488@nixpkgs.nixlore.dev>
References: <491488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491488/commits/6e418aa53dc4ad06edcca858277947661fe8b6d0
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Simple-Robotics/aligator/compare/v0.16.0...v0.18.0

Changelog: https://github.com/Simple-Robotics/aligator/blob/v0.18.0/CHANGELOG.md
---
 pkgs/by-name/al/aligator/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 0fdd49972d1c..811942810136 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -14,6 +14,7 @@
 
   # buildInputs
   fmt,
+  mimalloc,
 
   # propagatedBuildInputs
   suitesparse,
@@ -27,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aligator";
-  version = "0.16.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "Simple-Robotics";
     repo = "aligator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OyCJa2iTkCxVLooSKdVgBd0y7rHObo4vFcc56t48TSY=";
+    hash = "sha256-qdXZo7IvgcUFEJARwxpSaHJVRlZ6HdgRADPOiY3oCpk=";
   };
 
   outputs = [
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fmt
+    mimalloc
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     llvmPackages.openmp
