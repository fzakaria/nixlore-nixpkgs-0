From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/85] accelerate: disable test_env_var_device on Darwin
Date: Sun, 24 May 2026 16:41:28 +0000
Message-ID: <523674.patch.d3af9b654d24@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/d3af9b654d244c7066a562f6ad5d5d1def8d2c10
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
