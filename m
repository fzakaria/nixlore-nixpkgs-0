From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.mastodon-py: 2.2.2 -> 2.3.3
Date: Fri, 06 Nov 2026 01:23:54 +0000
Message-ID: <583840.patch.d35979fd7bdd@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/d35979fd7bddb6c0f0da0b0936fbf2aa4a86ea6e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/halcy/Mastodon.py/compare/v2.2.2...v2.3.3

Changelog: https://github.com/halcy/Mastodon.py/blob/v2.3.3/CHANGELOG.rst
---
 pkgs/development/python-modules/mastodon-py/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mastodon-py/default.nix b/pkgs/development/python-modules/mastodon-py/default.nix
index 198ac923c578..67813e5f6259 100644
--- a/pkgs/development/python-modules/mastodon-py/default.nix
+++ b/pkgs/development/python-modules/mastodon-py/default.nix
@@ -16,37 +16,38 @@
   pytest-vcr,
   requests-mock,
   setuptools,
+  websocket-client,
 }:
 
 buildPythonPackage rec {
   pname = "mastodon-py";
-  version = "2.2.2";
+  version = "2.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "halcy";
     repo = "Mastodon.py";
     tag = "v${version}";
-    hash = "sha256-/1oOouJjCCBCymfl9ps3eMDs099cqRY5f4j2jMKKBfE=";
+    hash = "sha256-c0AHqqb9nBKKccoEPx/jsUm4szGP/CEdBYQbFEAdEF4=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    blurhash
     decorator
     python-dateutil
-    python-magic
     requests
   ];
 
   optional-dependencies = {
     blurhash = [ blurhash ];
     grapheme = [ graphemeu ];
+    magic = [ python-magic ];
     webpush = [
       http-ece
       cryptography
     ];
+    websocket_streaming = [ websocket-client ];
   };
 
   nativeCheckInputs = [
