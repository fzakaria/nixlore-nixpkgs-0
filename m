From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpifileutils: 0.12 -> 0.12.1
Date: Sat, 07 Nov 2026 20:15:34 +0000
Message-ID: <584672.patch.fbb7fb311b8d@nixpkgs.nixlore.dev>
In-Reply-To: <584672@nixpkgs.nixlore.dev>
References: <584672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584672/commits/fbb7fb311b8da03cf277449cf2af2e6d3d4fbc31
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpifileutils/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpifileutils/package.nix b/pkgs/by-name/mp/mpifileutils/package.nix
index b910f8bb3b47..61e973000893 100644
--- a/pkgs/by-name/mp/mpifileutils/package.nix
+++ b/pkgs/by-name/mp/mpifileutils/package.nix
@@ -9,21 +9,26 @@
   dtcmp,
   libarchive,
   libcircle,
+  libcap,
+  python3,
   bzip2,
   openssl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpifileutils";
-  version = "0.12";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "hpc";
     repo = "mpifileutils";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WnjStOLWP/VsZyl2wPqR1Q+YqlJQRCQ4R50uOyqkWuM=";
+    hash = "sha256-OOuL51+NC13vae67wA94OWA6XJGDIwz9WtEMCNn0ptQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "dev"
@@ -33,12 +38,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    python3
+    mpi
   ];
   buildInputs = [
     attr
     dtcmp
     libarchive
     libcircle
+    libcap
     bzip2
     openssl
   ];
