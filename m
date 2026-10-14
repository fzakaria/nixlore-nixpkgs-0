From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cuda-pathfinder: normalise .git_archival.txt for a stable hash
Date: Wed, 14 Oct 2026 00:00:59 +0000
Message-ID: <573827.patch.184ab8525827@nixpkgs.nixlore.dev>
In-Reply-To: <573827@nixpkgs.nixlore.dev>
References: <573827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573827/commits/184ab8525827f7f0ff9a84cea2c16e0af04025ec
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub expands the export-subst'd .git_archival.txt when generating the
tarball, and its ref-names line lists every ref pointing at the tagged
commit. The source hash therefore changes whenever such a ref appears or
moves on, even though the tag does not. Keep only the tag; setuptools-scm
still resolves it to the right version. The hash is unchanged.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../development/python-modules/cuda-pathfinder/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
index 92013d7cec3e..e0ca2f6f0d78 100644
--- a/pkgs/development/python-modules/cuda-pathfinder/default.nix
+++ b/pkgs/development/python-modules/cuda-pathfinder/default.nix
@@ -22,6 +22,13 @@ buildPythonPackage (finalAttrs: {
     owner = "NVIDIA";
     repo = "cuda-python";
     tag = "cuda-pathfinder-v${finalAttrs.version}";
+    # GitHub expands the export-subst'd .git_archival.txt when generating the tarball. Its ref-names line lists every
+    # branch pointing at the tagged commit, so the hash changes when e.g. a release branch moves on, even though the tag
+    # did not. Keep only the tag, which setuptools-scm still resolves to the right version.
+    postFetch = ''
+      sed -i 's/^ref-names: .*$/ref-names: tag: cuda-pathfinder-v${finalAttrs.version}/' "$out/.git_archival.txt"
+      grep -qx 'ref-names: tag: cuda-pathfinder-v${finalAttrs.version}' "$out/.git_archival.txt"
+    '';
     hash = "sha256-QpfjtVZpNAa8R5ZyGJO7W0PGorWE/wnpUKCEyBQbYI8=";
   };
 
