From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-datemath: disable failing test
Date: Sat, 02 May 2026 19:51:44 +0000
Message-ID: <515951.patch.42d5a17427c4@nixpkgs.nixlore.dev>
In-Reply-To: <515951@nixpkgs.nixlore.dev>
References: <515951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515951/commits/42d5a17427c4ad785f429e8f98cb3c144877ccae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-datemath/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-datemath/default.nix b/pkgs/development/python-modules/python-datemath/default.nix
index b13b600121ae..c72487808714 100644
--- a/pkgs/development/python-modules/python-datemath/default.nix
+++ b/pkgs/development/python-modules/python-datemath/default.nix
@@ -35,6 +35,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "datemath" ];
 
+  disabledTests = [
+    # Test relies on timezone data that may not be present in the test environment
+    "testTimezone"
+  ];
+
   meta = {
     description = "Python module to emulate the date math used in SOLR and Elasticsearch";
     homepage = "https://github.com/nickmaccarthy/python-datemath";
