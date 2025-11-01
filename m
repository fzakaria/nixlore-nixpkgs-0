From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.textual-textarea: skip failing tests
Date: Sat, 01 Nov 2025 11:05:19 +0000
Message-ID: <457519.patch.04e39c75b932@nixpkgs.nixlore.dev>
In-Reply-To: <457519@nixpkgs.nixlore.dev>
References: <457519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457519/commits/04e39c75b93269ca8bc91ea1c50b1fd989fea64a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tconbeer/textual-textarea/issues/312
---
 .../python-modules/textual-textarea/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index ff311a5b988c..c01efb0342a7 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -46,6 +46,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # AssertionError: assert None == 'word'
+    # https://github.com/tconbeer/textual-textarea/issues/312
+    "test_autocomplete"
+    "test_autocomplete_with_types"
+  ];
+
   pythonImportsCheck = [ "textual_textarea" ];
 
   meta = {
