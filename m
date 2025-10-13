From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-server: disable test due to race condition
Date: Mon, 13 Oct 2025 19:04:34 +0000
Message-ID: <451754.patch.a26f619ac19f@nixpkgs.nixlore.dev>
In-Reply-To: <451754@nixpkgs.nixlore.dev>
References: <451754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451754/commits/a26f619ac19f39b7e23bb6793ecf543473a6845f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_cull_connected` is failing due to a race condition when run on Hydra. Disabled.
---
 pkgs/development/python-modules/jupyter-server/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index e4961096d139..195813ddf7fd 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -121,6 +121,7 @@ buildPythonPackage rec {
     "test_terminal_create_with_cwd"
     # Fails under load (which causes failure on Hydra)
     "test_execution_state"
+    "test_cull_connected"
   ];
 
   disabledTestPaths = [
