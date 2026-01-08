From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyarrow: disable test that breaks on Darwin
Date: Thu, 08 Jan 2026 02:25:49 +0000
Message-ID: <477944.patch.7dead073251c@nixpkgs.nixlore.dev>
In-Reply-To: <477944@nixpkgs.nixlore.dev>
References: <477944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477944/commits/7dead073251cc4c0453a57095e104f833398ea98
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 95d6683bc2b9..b0b0b25b59b4 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -150,7 +150,13 @@ buildPythonPackage rec {
     "pyarrow/tests/test_fs.py::test_filesystem_from_uri_gcs"
   ];
 
-  disabledTests = [ "GcsFileSystem" ];
+  disabledTests = [
+    "GcsFileSystem"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Operation not permitted: '/usr/share/zoneinfo'
+    "test_timezone_absent"
+  ];
 
   preCheck = ''
     export PARQUET_TEST_DATA="${arrow-cpp.PARQUET_TEST_DATA}"
