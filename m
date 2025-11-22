From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.symbex: disable one test due to Pydantic error
Date: Sat, 22 Nov 2025 18:43:20 +0000
Message-ID: <464066.patch.93e357f84c58@nixpkgs.nixlore.dev>
In-Reply-To: <464066@nixpkgs.nixlore.dev>
References: <464066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464066/commits/93e357f84c589f699f5da15fc599fd3bcd615b91
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/symbex/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/symbex/default.nix b/pkgs/development/python-modules/symbex/default.nix
index 47405f4b8223..9ba9957900af 100644
--- a/pkgs/development/python-modules/symbex/default.nix
+++ b/pkgs/development/python-modules/symbex/default.nix
@@ -35,6 +35,12 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  disabledTests = [
+    # Fails with `TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...`
+    # https://github.com/simonw/symbex/issues/48
+    "test_errors"
+  ];
+
   meta = {
     description = "Find the Python code for specified symbols";
     homepage = "https://github.com/simonw/symbex";
