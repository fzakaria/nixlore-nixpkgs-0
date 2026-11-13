From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mvapich: ensure mpi.pc pkg-config file exists to fix scalapack's pkg-config
Date: Fri, 13 Nov 2026 14:33:30 +0000
Message-ID: <587707.patch.15f423537422@nixpkgs.nixlore.dev>
In-Reply-To: <587707@nixpkgs.nixlore.dev>
References: <587707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587707/commits/15f423537422aee45afeeddc7238ba751f2b0701
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvapich/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mv/mvapich/package.nix b/pkgs/by-name/mv/mvapich/package.nix
index 8f2f0b25fd2e..bbe26afe0461 100644
--- a/pkgs/by-name/mv/mvapich/package.nix
+++ b/pkgs/by-name/mv/mvapich/package.nix
@@ -136,6 +136,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $benchmarks
     moveToOutput "libexec/osu-micro-benchmarks/" $benchmarks
+
+    # Create a mpi.pc symlink
+    ln -s $dev/lib/pkgconfig/mvapich.pc $dev/lib/pkgconfig/mpi.pc
   '';
 
   # Ensure the default compilers are the ones mvapich was built with
