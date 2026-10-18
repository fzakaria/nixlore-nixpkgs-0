From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: fix for Mesa 26.2.4
Date: Sun, 18 Oct 2026 11:41:50 +0000
Message-ID: <575578.patch.6d615949fc85@nixpkgs.nixlore.dev>
In-Reply-To: <575578@nixpkgs.nixlore.dev>
References: <575578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575578/commits/6d615949fc85c978074eecf52398db490b0d374e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch upstream PRs:
https://github.com/OrcaSlicer/OrcaSlicer/pull/15873
https://github.com/OrcaSlicer/OrcaSlicer/pull/16109

These fix some GL context stuff, fixing a Segfault on Linux >=7.2.9 with Mesa >= 26.2.4.
---
 pkgs/by-name/or/orca-slicer/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 9323d5e47af2..44a3ceb94b70 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -141,6 +141,18 @@ clangStdenv.mkDerivation (finalAttrs: {
       hash = "sha256-hgQeagPhS3aNQoFSq0S+Ch60ygm81uHMIvGopw/AZT8=";
     })
 
+    # some patches are required for linux kernel 7.2.9 / Mesa 26.2.4 or else some GL stuff crashes
+    (fetchpatch {
+      name = "pr-15873-fix-slice-crash.patch";
+      url = "https://github.com/OrcaSlicer/OrcaSlicer/commit/42009cf385381216d86b724c2c8532a497463b61.patch";
+      hash = "sha256-9GpG8S6PgaAylW/sI3mriRdZ+2sck381pVewN6xVNmE=";
+    })
+    (fetchpatch {
+      name = "pr-16109-fix-toolpath-freeze.patch";
+      url = "https://github.com/OrcaSlicer/OrcaSlicer/commit/36fb9905e5f99fc2bb1a1beef51c1acb9866c7dc.patch";
+      hash = "sha256-zijJ47O1H8x37uz0oxSqvPwvpIKFjAPb3kjEtW0wp/Y=";
+    })
+
     # Pick https://github.com/prusa3d/PrusaSlicer/pull/14207 to remove unused and insecure ilmbase dependency
     ./patches/no-ilmbase.patch
   ];
