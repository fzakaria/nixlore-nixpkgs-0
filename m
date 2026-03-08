From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.datashader: fix build
Date: Sun, 08 Mar 2026 15:57:06 +0000
Message-ID: <497939.patch.5e4277d4c386@nixpkgs.nixlore.dev>
In-Reply-To: <497939@nixpkgs.nixlore.dev>
References: <497939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497939/commits/5e4277d4c386654e68dad6dff45e82dc13628319
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download_data.py file was causing the tests to fail by trying to
download data.
This file have been excluded from the test path.
---
 pkgs/development/python-modules/datashader/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/datashader/default.nix b/pkgs/development/python-modules/datashader/default.nix
index 0ae4dce1fb7e..71fa33b6511c 100644
--- a/pkgs/development/python-modules/datashader/default.nix
+++ b/pkgs/development/python-modules/datashader/default.nix
@@ -59,6 +59,10 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  disabledTestPaths = [
+    "scripts/download_data.py"
+  ];
+
   pythonImportsCheck = [ "datashader" ];
 
   meta = {
