From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] {apptainer,singularity}: bump tests memSize for high core-count builders
Date: Sat, 07 Nov 2026 17:47:44 +0000
Message-ID: <584605.patch.8c3f8b9f30a5@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/8c3f8b9f30a5b9e2a496fe81d5336c5eb4b7cdfc
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mksquashfs scales its memory requirement with the number of processors
(all host CPUs by default), so the 1 GB build VM failed on builders with
many cores (e.g. 64). Bump memSize to 4096 MB.

(cherry picked from commit 19dcbde3c6a9c757a0e30afe419451fa4c3b31df)
---
 pkgs/applications/virtualization/singularity/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index 7edf7607bfd7..44b979fe0ebb 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -307,6 +307,10 @@ in
               hello
               cowsay
             ];
+            # mksquashfs scales its memory requirement with the number of
+            # processors (all host CPUs by default). Give the build VM enough
+            # memory to cope with high core-count builders.
+            memSize = 4096;
             singularity = finalAttrs.finalPackage;
           };
         };
