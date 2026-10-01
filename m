From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] python3Packages.datasets: 4.5.0 -> 5.1.0
Date: Thu, 01 Oct 2026 08:54:47 +0000
Message-ID: <568954.patch.a3b6c37f17a1@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/a3b6c37f17a1c21562f9da2fc253d94276188201
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/datasets/compare/4.5.0...5.1.0

Changelog: https://github.com/huggingface/datasets/releases/tag/5.1.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/datasets/default.nix       | 22 +++----------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index 3fc65b8e5010..5528e2634623 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -9,27 +9,26 @@
   dill,
   filelock,
   fsspec,
-  httpx,
   huggingface-hub,
   multiprocess,
   numpy,
   pandas,
   pyarrow,
   pyyaml,
-  requests,
   tqdm,
   xxhash,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "datasets";
-  version = "4.5.0";
+  version = "5.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "datasets";
     tag = finalAttrs.version;
-    hash = "sha256-K8JqIbYz3ZfT1t1h5dRGCo9kBQp0E+kElqzaw2InaOI=";
+    hash = "sha256-lQL9DeEU5FdPQESO7kwsV9zl8UHwweFKeFhp1587EYc=";
   };
 
   build-system = [
@@ -40,35 +39,20 @@ buildPythonPackage (finalAttrs: {
     dill
     filelock
     fsspec
-    httpx
     huggingface-hub
     multiprocess
     numpy
     pandas
     pyarrow
     pyyaml
-    requests
     tqdm
     xxhash
   ]
   ++ fsspec.optional-dependencies.http;
 
-  pythonRelaxDeps = [
-    # https://github.com/huggingface/datasets/blob/a256b85cbc67aa3f0e75d32d6586afc507cf535b/setup.py#L117
-    # "pin until dill has official support for determinism"
-    "dill"
-    # https://github.com/huggingface/datasets/blob/4.5.0/setup.py#L127
-    "multiprocess"
-    # https://github.com/huggingface/datasets/blob/4.5.0/setup.py#L130
-    "fsspec"
-  ];
-
   # Tests require pervasive internet access
   doCheck = false;
 
-  # Module import will attempt to create a cache directory
-  postFixup = "export HF_MODULES_CACHE=$TMPDIR";
-
   pythonImportsCheck = [ "datasets" ];
 
   passthru = {
