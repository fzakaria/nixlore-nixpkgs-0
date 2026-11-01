From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {apptainer,singularity}: bump tests memSize for high core-count builders
Date: Sun, 01 Nov 2026 21:03:01 +0000
Message-ID: <581933.patch.19dcbde3c6a9@nixpkgs.nixlore.dev>
In-Reply-To: <581933@nixpkgs.nixlore.dev>
References: <581933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581933/commits/19dcbde3c6a9c757a0e30afe419451fa4c3b31df
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mksquashfs scales its memory requirement with the number of processors
(all host CPUs by default), so the 1 GB build VM failed on builders with
many cores (e.g. 64). Bump memSize to 4096 MB.
---
 pkgs/applications/virtualization/singularity/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index 76cd2298a304..f54947a7fb78 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -306,6 +306,10 @@ in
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
