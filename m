From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eth-utils: disable failing typing tests
Date: Fri, 22 May 2026 18:08:39 +0000
Message-ID: <523103.patch.d6c392b6f16a@nixpkgs.nixlore.dev>
In-Reply-To: <523103@nixpkgs.nixlore.dev>
References: <523103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523103/commits/d6c392b6f16abb0d81080b59b3854651007520ce
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matching on mypy output is brittle.

Hydra: https://hydra.nixos.org/build/329150192
---
 pkgs/development/python-modules/eth-utils/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
index de900bd0fe23..d708272873c1 100644
--- a/pkgs/development/python-modules/eth-utils/default.nix
+++ b/pkgs/development/python-modules/eth-utils/default.nix
@@ -49,6 +49,12 @@ buildPythonPackage rec {
 
   disabledTests = [ "test_install_local_wheel" ];
 
+  disabledTestPaths = [
+    # Typing tests fail like:
+    #   Revealed type is "builtins.tuple[builtins.int, ...]"
+    "tests/core/functional-utils/test_type_inference.py"
+  ];
+
   meta = {
     changelog = "https://github.com/ethereum/eth-utils/blob/${src.rev}/docs/release_notes.rst";
     description = "Common utility functions for codebases which interact with ethereum";
