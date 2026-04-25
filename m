From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] accelerate: disable test_env_var_device on Darwin
Date: Sat, 25 Apr 2026 22:32:36 +0000
Message-ID: <513504.patch.bf8cd908e859@nixpkgs.nixlore.dev>
In-Reply-To: <513504@nixpkgs.nixlore.dev>
References: <513504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513504/commits/bf8cd908e859d6b8ac7bcae71ac4db5ed115bd51
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torch.mps lacks the set_device attribute, causing this test to fail on macOS.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/development/python-modules/accelerate/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index a97f2498d6e2..2475e1bafa99 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -181,6 +181,9 @@ buildPythonPackage (finalAttrs: {
 
     # ImportError: cannot import name 'PretrainedConfig' from 'transformers.modeling_utils'
     "test_nested_hook"
+
+    # torch.mps does not have set_device attribute
+    "test_env_var_device"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # RuntimeError: torch_shm_manager: execl failed: Permission denied
