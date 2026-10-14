From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cuda-core: normalise .git_archival.txt for a stable hash
Date: Wed, 14 Oct 2026 00:01:00 +0000
Message-ID: <573827.patch.5ab83e4a26c2@nixpkgs.nixlore.dev>
In-Reply-To: <573827@nixpkgs.nixlore.dev>
References: <573827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573827/commits/5ab83e4a26c27bd99c4d08e2f8f6b7ff9a5115b3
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
 pkgs/development/python-modules/cuda-core/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index eb6e1e74423e..4db759088e95 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -40,6 +40,13 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     owner = "NVIDIA";
     repo = "cuda-python";
     tag = "cuda-core-v${finalAttrs.version}";
+    # GitHub expands the export-subst'd .git_archival.txt when generating the tarball. Its ref-names line lists every
+    # branch pointing at the tagged commit, so the hash changes when e.g. a release branch moves on, even though the tag
+    # did not. Keep only the tag, which setuptools-scm still resolves to the right version.
+    postFetch = ''
+      sed -i 's/^ref-names: .*$/ref-names: tag: cuda-core-v${finalAttrs.version}/' "$out/.git_archival.txt"
+      grep -qx 'ref-names: tag: cuda-core-v${finalAttrs.version}' "$out/.git_archival.txt"
+    '';
     hash = "sha256-SRy/hnOzzb4wUCLOre4k326RNhYI0650XzC8Dc9kf/M=";
   };
 
