From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libvdwxc: unstable-24.02.2020 -> 0.5.0
Date: Fri, 16 Oct 2026 13:36:53 +0000
Message-ID: <574846.patch.dbd587f19454@nixpkgs.nixlore.dev>
In-Reply-To: <574846@nixpkgs.nixlore.dev>
References: <574846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574846/commits/dbd587f1945477d3238e6030bdac5990ea59b349
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvdwxc/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libvdwxc/package.nix b/pkgs/by-name/li/libvdwxc/package.nix
index 31ebc5a0eb37..43026a80d15e 100644
--- a/pkgs/by-name/li/libvdwxc/package.nix
+++ b/pkgs/by-name/li/libvdwxc/package.nix
@@ -8,16 +8,15 @@
   mpi,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libvdwxc";
-  # Stable version has non-working MPI detection.
-  version = "unstable-24.02.2020";
+  version = "0.5.0";
 
   src = fetchFromGitLab {
     owner = "libvdwxc";
     repo = "libvdwxc";
-    rev = "92f4910c6ac88e111db2fb3a518089d0510c53b0";
-    hash = "sha256-RrfojLbCoguhfkhNSwxebPUaCwp7Cf2sb4tZF3eW97A=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-4qmE8P3hweX3lSmMKdiuCIKDE8jw8smiOO9AEkSXCEM=";
   };
 
   nativeBuildInputs = [
@@ -61,4 +60,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.sheepforce ];
   };
-}
+})
