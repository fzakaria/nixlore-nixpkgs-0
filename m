From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.time-machine: fix build on exotic platforms
Date: Thu, 08 Oct 2026 18:10:17 +0000
Message-ID: <571813.patch.663137ef9bba@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/663137ef9bba4e85ad75267eb93a6f070ec22b1b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/time-machine/default.nix          | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index 2568dc6bbffe..88eb06d6cd87 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   freezegun,
   hypothesis,
   pytestCheckHook,
@@ -23,6 +24,17 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-9ocj5RsjmHtXjcueDJE4v9QvpeFXgPSNam1Wct0q89o=";
   };
 
+  # Only use -mno-omit-leaf-frame-pointer where supported
+  # https://github.com/adamchainz/time-machine/pull/692
+  # FIXME: remove in next update
+  patches = lib.optionals (!stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.isAarch64) [
+    (fetchpatch2 {
+      url = "https://github.com/adamchainz/time-machine/commit/42b65d0bc3c08fc4647ecf3375b6119a2be56b34.patch?full_index=1";
+      excludes = [ "docs/changelog.rst" ];
+      hash = "sha256-dlmOk7zwHF7/SVawmrwXHc7+BEqBrk37uT7GcZwVz+E=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [ python-dateutil ];
