From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-server: disable timing sensitive test
Date: Sat, 04 Oct 2025 03:52:39 +0000
Message-ID: <448424.patch.7034382b82c2@nixpkgs.nixlore.dev>
In-Reply-To: <448424@nixpkgs.nixlore.dev>
References: <448424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448424/commits/7034382b82c27e532f50d8baaed939800d4b815e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_execution_state fails on x86_64-darwin due to timing differences under load (exacerbated by Rosetta).
---
 pkgs/development/python-modules/jupyter-server/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index 292c3fa2744e..e4961096d139 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -119,6 +119,8 @@ buildPythonPackage rec {
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # TypeError: the JSON object must be str, bytes or bytearray, not NoneType
     "test_terminal_create_with_cwd"
+    # Fails under load (which causes failure on Hydra)
+    "test_execution_state"
   ];
 
   disabledTestPaths = [
