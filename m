From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] proxsuite: 0.7.2 -> 0.7.3
Date: Tue, 12 May 2026 18:15:52 +0000
Message-ID: <519501.patch.6572ed6bd64b@nixpkgs.nixlore.dev>
In-Reply-To: <519501@nixpkgs.nixlore.dev>
References: <519501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519501/commits/6572ed6bd64b9305c9a00ed9eea9aa7d52dbad37
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simple-robotics/proxsuite/compare/v0.7.2...v0.7.3
---
 pkgs/by-name/pr/proxsuite/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/proxsuite/package.nix b/pkgs/by-name/pr/proxsuite/package.nix
index 9b7ff3a213e2..039ee5746f7a 100644
--- a/pkgs/by-name/pr/proxsuite/package.nix
+++ b/pkgs/by-name/pr/proxsuite/package.nix
@@ -27,13 +27,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxsuite";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "simple-robotics";
     repo = "proxsuite";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1+a5tFOlEwzhGZtll35EMFceD0iUOOQCbwJd9NcFDlk=";
+    hash = "sha256-qJZQV9vNLQ/rtPMRdAfjwrYExyyDC2OP8uVeywkQ56Y=";
   };
 
   patches = [
@@ -41,13 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-cmake-python-version.patch
   ];
 
-  # ref. https://github.com/Simple-Robotics/proxsuite/pull/408 merged upstream
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 3.10)" \
-      "cmake_minimum_required(VERSION 3.22)"
-  '';
-
   outputs = [
     "doc"
     "out"
