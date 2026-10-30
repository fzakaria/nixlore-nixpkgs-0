From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] udocker: use apptainer instead of singularity (Sylab's SingularityCE)
Date: Fri, 30 Oct 2026 09:06:16 +0000
Message-ID: <580880.patch.28a1d50cd19a@nixpkgs.nixlore.dev>
In-Reply-To: <580880@nixpkgs.nixlore.dev>
References: <580880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580880/commits/28a1d50cd19a86ad37c4870eda8acc4a65fedfb4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udocker 1.3.10 has switched its default dependency from Singularity to Apptainer.
---
 pkgs/by-name/ud/udocker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ud/udocker/package.nix b/pkgs/by-name/ud/udocker/package.nix
index c9c59cd4ba35..af7abde38201 100644
--- a/pkgs/by-name/ud/udocker/package.nix
+++ b/pkgs/by-name/ud/udocker/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  singularity,
+  apptainer,
   python3Packages,
   testers,
   udocker,
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # crun patchelf proot runc fakechroot
   # are download statistically linked during runtime
   buildInputs = [
-    singularity
+    apptainer
   ];
 
   build-system = with python3Packages; [
