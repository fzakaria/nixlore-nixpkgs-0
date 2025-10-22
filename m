From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] python3.pkgs.pymorphy2-dicts-ru: use pyproject attribute
Date: Wed, 22 Oct 2025 08:56:59 +0000
Message-ID: <454488.patch.b2a38b0bfadb@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/b2a38b0bfadb10e503bb07cc9a8a117a461455bb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymorphy2-dicts-ru/default.nix        | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
index 9155377b120a..b273ef8eef7e 100644
--- a/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
+++ b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
@@ -2,18 +2,25 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+
+  # build-system
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pymorphy2-dicts-ru";
   version = "2.4.417127.4579844";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-eMrQOtymBQIavTh6Oy61FchRuG6UaCoe8jVKLHT8wZY=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   # has no tests
   doCheck = false;
 
