From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/53] python3Packages.mastodon-py: 2.0.1 -> 2.1.3
Date: Thu, 04 Sep 2025 14:03:50 +0000
Message-ID: <440176.patch.b7e69f4e6542@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/b7e69f4e6542432c1980731290de2d0138035f8c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/halcy/Mastodon.py/blob/v2.1.3/CHANGELOG.rst
---
 .../python-modules/mastodon-py/default.nix    | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mastodon-py/default.nix b/pkgs/development/python-modules/mastodon-py/default.nix
index 5d4a9cb16761..db379ce76706 100644
--- a/pkgs/development/python-modules/mastodon-py/default.nix
+++ b/pkgs/development/python-modules/mastodon-py/default.nix
@@ -5,6 +5,7 @@
   blurhash,
   cryptography,
   decorator,
+  grapheme,
   http-ece,
   python-dateutil,
   python-magic,
@@ -19,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "mastodon-py";
-  version = "2.0.1";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "halcy";
     repo = "Mastodon.py";
     tag = "v${version}";
-    hash = "sha256-Sqvn7IIzkGnIjMGek1QS4pLXI+LoKykJsVnr/X1QH7U=";
+    hash = "sha256-aLoAuuUvesXu5D261MTcexixUxZST12fm1kKB/JChWY=";
   };
 
   build-system = [ setuptools ];
@@ -41,6 +42,7 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     blurhash = [ blurhash ];
+    grapheme = [ grapheme ];
     webpush = [
       http-ece
       cryptography
@@ -54,14 +56,14 @@ buildPythonPackage rec {
     pytest-vcr
     requests-mock
   ]
-  ++ lib.flatten (builtins.attrValues optional-dependencies);
+  ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  disabledTests = [
-    "test_notifications_dismiss_pre_2_9_2"
-    "test_status_card_pre_2_9_2"
-    "test_stream_user_direct"
-    "test_stream_user_local"
-  ];
+  # disabledTests = [
+  #   "test_notifications_dismiss_pre_2_9_2"
+  #   "test_status_card_pre_2_9_2"
+  #   "test_stream_user_direct"
+  #   "test_stream_user_local"
+  # ];
 
   pythonImportsCheck = [ "mastodon" ];
 
