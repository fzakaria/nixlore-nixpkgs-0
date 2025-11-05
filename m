From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.swh-storage: disable failing tests, unbreak
Date: Wed, 05 Nov 2025 17:49:57 +0000
Message-ID: <458890.patch.8dbd3852d7b6@nixpkgs.nixlore.dev>
In-Reply-To: <458890@nixpkgs.nixlore.dev>
References: <458890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458890/commits/8dbd3852d7b6fd00f6aea942c40327a43377ee4d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-storage/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/swh-storage/default.nix b/pkgs/development/python-modules/swh-storage/default.nix
index 74e312d07606..edaa8eefc617 100644
--- a/pkgs/development/python-modules/swh-storage/default.nix
+++ b/pkgs/development/python-modules/swh-storage/default.nix
@@ -90,6 +90,9 @@ buildPythonPackage rec {
     "swh/storage/tests/test_cli_cassandra.py"
     # Failing tests
     "swh/storage/tests/test_cli_object_references.py"
+    # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
+    "swh/storage/tests/masking/test_cli.py"
+    "swh/storage/tests/blocking/test_cli.py"
   ];
 
   meta = {
