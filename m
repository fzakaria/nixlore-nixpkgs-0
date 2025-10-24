From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colbert-ai: 0.2.21 -> 0.2.22
Date: Fri, 24 Oct 2025 02:35:18 +0000
Message-ID: <455112.patch.ac5783dd7052@nixpkgs.nixlore.dev>
In-Reply-To: <455112@nixpkgs.nixlore.dev>
References: <455112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455112/commits/ac5783dd70521556acd1425344f6c6738abd3169
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colbert-ai/default.nix         | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/colbert-ai/default.nix b/pkgs/development/python-modules/colbert-ai/default.nix
index 5b4ebfdeb2c4..1acc4f3ef12a 100644
--- a/pkgs/development/python-modules/colbert-ai/default.nix
+++ b/pkgs/development/python-modules/colbert-ai/default.nix
@@ -23,26 +23,15 @@
 
 buildPythonPackage rec {
   pname = "colbert-ai";
-  version = "0.2.21";
+  version = "0.2.22";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "colbert_ai";
-    hash = "sha256-qNb9tOInLysI7Tf45QlgchYNhBXR5AWFdRiYt35iW6s=";
+    hash = "sha256-AK/P711xXw06cGvpDStbdKK7fEAgc4B861UVwAJqiIY=";
   };
 
-  # ImportError: cannot import name 'AdamW' from 'transformers'
-  # https://github.com/stanford-futuredata/ColBERT/pull/390
-  postPatch = ''
-    substituteInPlace colbert/training/training.py \
-      --replace-fail \
-      "from transformers import AdamW, get_linear_schedule_with_warmup" \
-      "from transformers import get_linear_schedule_with_warmup; from torch.optim import AdamW"
-  '';
-
-  pythonRemoveDeps = [ "git-python" ];
-
   build-system = [
     setuptools
   ];
