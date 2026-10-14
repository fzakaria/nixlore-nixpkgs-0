From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.cuda-bindings: normalise .git_archival.txt for stable hashes
Date: Wed, 14 Oct 2026 00:01:01 +0000
Message-ID: <573827.patch.c0bb60477dc8@nixpkgs.nixlore.dev>
In-Reply-To: <573827@nixpkgs.nixlore.dev>
References: <573827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573827/commits/c0bb60477dc8b9593eb634a345e4e45d14217948
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub expands the export-subst'd .git_archival.txt when generating the
tarball, and its ref-names line lists every ref pointing at the tagged
commit. The tag v13.4.3 never moved, but its tarball now lists
refs/pull/2937/head, which broke the 13.4 hash. Keep only the tag;
setuptools-scm still resolves it to the right version.

This changes the 13.2 hash (its tarball also lists the
cuda-pathfinder-v1.4.2 tag) and fixes the 13.4 one. 12.9 and 13.3 keep
their hashes. 13.0 and 13.1 ship no .git_archival.txt.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/development/python-modules/cuda-bindings/13_2.nix |  2 +-
 pkgs/development/python-modules/cuda-bindings/13_4.nix |  2 +-
 .../python-modules/cuda-bindings/default.nix           | 10 ++++++++++
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/13_2.nix b/pkgs/development/python-modules/cuda-bindings/13_2.nix
index a2ce0c462b39..c120085cd946 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_2.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_2.nix
@@ -4,7 +4,7 @@
 }:
 {
   version = "13.2.0";
-  sourceHash = "sha256-VOaRjZwg1phGjkOeXjWMcs/vjlPMNKiVSKyKrQG5ohM=";
+  sourceHash = "sha256-l3/FleN2MSpEw2g4b+t4qduOHvZWW74D6sv+h/0xmws=";
 
   nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_2.patch {
     inherit (cudaLibPaths)
diff --git a/pkgs/development/python-modules/cuda-bindings/13_4.nix b/pkgs/development/python-modules/cuda-bindings/13_4.nix
index da6994670947..3d09aaddf831 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_4.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_4.nix
@@ -4,7 +4,7 @@
 }:
 {
   version = "13.4.3";
-  sourceHash = "sha256-16NibQw7HZT+Kh7tM3ovi/MQybfmU3vQ30tI8h3gKsc=";
+  sourceHash = "sha256-QwOwUxMArtOKtHluh3pCTK8Hu46zM+A3FfPWOLNDcfg=";
 
   nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_4.patch {
     inherit (cudaLibPaths)
diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index b04cc65a69be..24eafaad0a28 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -84,6 +84,16 @@ buildPythonPackage (finalAttrs: {
     owner = "NVIDIA";
     repo = "cuda-python";
     tag = "v${finalAttrs.version}";
+    # GitHub expands the export-subst'd .git_archival.txt when generating the tarball. Its ref-names line lists every
+    # branch pointing at the tagged commit, so the hash changes when e.g. a release branch moves on, even though the tag
+    # did not. Keep only the tag, which setuptools-scm still resolves to the right version. 13.0 and 13.1 ship no
+    # .git_archival.txt.
+    postFetch = ''
+      if [[ -f "$out/.git_archival.txt" ]]; then
+        sed -i 's/^ref-names: .*$/ref-names: tag: v${finalAttrs.version}/' "$out/.git_archival.txt"
+        grep -qx 'ref-names: tag: v${finalAttrs.version}' "$out/.git_archival.txt"
+      fi
+    '';
     hash = versionSpecificAttrs.sourceHash;
   };
 
