From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.htmldate: 1.10.0 -> 1.11.0
Date: Fri, 02 Oct 2026 17:22:39 +0000
Message-ID: <569519.patch.d89fca281231@nixpkgs.nixlore.dev>
In-Reply-To: <569519@nixpkgs.nixlore.dev>
References: <569519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569519/commits/d89fca281231e1d55c54cfe3f11c841ffb96b889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbar/htmldate/compare/v1.10.0...v1.11.0
---
 .../python-modules/htmldate/default.nix       | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/htmldate/default.nix b/pkgs/development/python-modules/htmldate/default.nix
index 805efeb1cd04..98482c0e5e58 100644
--- a/pkgs/development/python-modules/htmldate/default.nix
+++ b/pkgs/development/python-modules/htmldate/default.nix
@@ -5,7 +5,6 @@
   dateparser,
   faust-cchardet,
   fetchFromGitHub,
-  fetchpatch,
   lxml,
   pytestCheckHook,
   python-dateutil,
@@ -15,25 +14,16 @@
 
 buildPythonPackage rec {
   pname = "htmldate";
-  version = "1.10.0";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adbar";
     repo = "htmldate";
     tag = "v${version}";
-    hash = "sha256-3qtksgzqcgWtUv81Aqeh0nTWYnH0PjPLG4NuYChbV0g=";
+    hash = "sha256-ehhhM3AmZq5CzNzSYDsuX2/0F3M4GzylYqxa+UZY5D4=";
   };
 
-  patches = [
-    # https://github.com/adbar/htmldate/pull/199
-    (fetchpatch {
-      name = "fix-tests-with-dateparser-1.4.2.patch";
-      url = "https://github.com/adbar/htmldate/commit/14c70c4944f1a6950bedaf8b6e46b6ec726984b8.patch";
-      hash = "sha256-rtRUk9lGsNQyOZ5RAjvMP5JRa4WGWdo0Xzh0OvskYPs=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -44,7 +34,11 @@ buildPythonPackage rec {
     urllib3
   ];
 
-  pythonRelaxDeps = [ "lxml" ];
+  pythonRelaxDeps = [
+    "charset_normalizer"
+    "lxml"
+    "urllib3"
+  ];
 
   optional-dependencies = {
     speed = [
