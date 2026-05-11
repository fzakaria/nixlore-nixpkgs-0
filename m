From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hebg: disable test_exec_codegen
Date: Mon, 11 May 2026 16:35:54 +0000
Message-ID: <519069.patch.13ea07d7d82d@nixpkgs.nixlore.dev>
In-Reply-To: <519069@nixpkgs.nixlore.dev>
References: <519069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519069/commits/13ea07d7d82d5b0ec7375041820a3c43f402717f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hebg/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/hebg/default.nix b/pkgs/development/python-modules/hebg/default.nix
index 5bf209fe7a7b..01cca8dd7dec 100644
--- a/pkgs/development/python-modules/hebg/default.nix
+++ b/pkgs/development/python-modules/hebg/default.nix
@@ -44,6 +44,12 @@ buildPythonPackage rec {
     pytest-mock
   ];
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { MPLBACKEND = "Agg"; };
+
+  disabledTests = [
+    # exec()'d class no longer leaks into locals() under PEP 667
+    "test_exec_codegen"
+  ];
+
   pythonImportsCheck = [ "hebg" ];
 
   meta = {
