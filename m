From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openmpi: ensure mpi.pc pkg-config file exists to fix scalapack's pkg-config
Date: Fri, 13 Nov 2026 14:33:28 +0000
Message-ID: <587707.patch.b7c1122ed51d@nixpkgs.nixlore.dev>
In-Reply-To: <587707@nixpkgs.nixlore.dev>
References: <587707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587707/commits/b7c1122ed51d3775d6d43eaade46dc15b2ffc5f0
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmpi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index b99dd9da3008..4a66205e170f 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -258,6 +258,9 @@ stdenv.mkDerivation (finalAttrs: {
         ''))
         (lib.concatStringsSep "\n")
       ]}
+
+      # Create an mpi.pc symlink for scalapack
+      ln -s $dev/lib/pkgconfig/ompi.pc $dev/lib/pkgconfig/mpi.pc
     '';
 
   postFixup = ''
