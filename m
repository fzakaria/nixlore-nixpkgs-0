From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.accelerate: link transformers into test code
Date: Mon, 02 Mar 2026 23:59:06 +0000
Message-ID: <496019.patch.8a47eb695147@nixpkgs.nixlore.dev>
In-Reply-To: <496019@nixpkgs.nixlore.dev>
References: <496019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496019/commits/8a47eb6951478895d6a461b669d060506cffb622
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/accelerate/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index 0b47f04e3e60..5870e0aaf460 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -66,6 +66,9 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # pytest fails without this on darwin
+  checkInputs = lib.optionals stdenv.hostPlatform.isDarwin [ transformers ];
+
   preCheck = lib.optionalString config.cudaSupport ''
     export TRITON_PTXAS_PATH="${lib.getExe' cudatoolkit "ptxas"}"
   '';
@@ -165,9 +168,6 @@ buildPythonPackage (finalAttrs: {
 
     # Illegal instruction (x86_64) / Trace/BPT Error 5 (aarch64)
     "test_can_pickle_dataloader"
-
-    # ImportError: cannot import name 'PretrainedConfig' from 'transformers.modeling_utils'
-    "test_nested_hook"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # RuntimeError: torch_shm_manager: execl failed: Permission denied
