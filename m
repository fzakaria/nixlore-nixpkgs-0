From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pytablewriter: relax typepy
Date: Sun, 17 May 2026 06:11:05 +0000
Message-ID: <521166.patch.6d498f1f111a@nixpkgs.nixlore.dev>
In-Reply-To: <521166@nixpkgs.nixlore.dev>
References: <521166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521166/commits/6d498f1f111a9ad13a9a7d9c718891b3902a8d44
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytablewriter/default.nix           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytablewriter/default.nix b/pkgs/development/python-modules/pytablewriter/default.nix
index b85622c3e8de..83baf25ca14c 100644
--- a/pkgs/development/python-modules/pytablewriter/default.nix
+++ b/pkgs/development/python-modules/pytablewriter/default.nix
@@ -19,6 +19,7 @@
   typepy,
   xlsxwriter,
   xlwt,
+  pythonRelaxDepsHook,
 }:
 
 buildPythonPackage rec {
@@ -33,7 +34,10 @@ buildPythonPackage rec {
     hash = "sha256-YuuSMKTSG3oybvA6TDWNnGg4EiDAw2tRlM0S9mBQlkc=";
   };
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    setuptools-scm
+    pythonRelaxDepsHook
+  ];
 
   dependencies = [
     dataproperty
@@ -101,6 +105,10 @@ buildPythonPackage rec {
     "test/writer/test_elasticsearch_writer.py"
   ];
 
+  pythonRelaxDeps = [
+    "typepy"
+  ];
+
   meta = {
     description = "Library to write a table in various formats";
     homepage = "https://github.com/thombashi/pytablewriter";
