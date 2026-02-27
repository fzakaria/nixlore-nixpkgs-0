From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.accelerate: disable test that fails on Darwin under nixpkgs-review
Date: Fri, 27 Feb 2026 05:12:18 +0000
Message-ID: <494591.patch.8782ed0ea93b@nixpkgs.nixlore.dev>
In-Reply-To: <494591@nixpkgs.nixlore.dev>
References: <494591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494591/commits/8782ed0ea93b43f6deed67d80e95be2ecb8f8630
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/accelerate/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index 4fecc975b934..0b47f04e3e60 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -165,6 +165,9 @@ buildPythonPackage (finalAttrs: {
 
     # Illegal instruction (x86_64) / Trace/BPT Error 5 (aarch64)
     "test_can_pickle_dataloader"
+
+    # ImportError: cannot import name 'PretrainedConfig' from 'transformers.modeling_utils'
+    "test_nested_hook"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # RuntimeError: torch_shm_manager: execl failed: Permission denied
