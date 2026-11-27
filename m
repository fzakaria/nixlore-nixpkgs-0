From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-legacy: add missing dependencies
Date: Fri, 27 Nov 2026 00:32:01 +0000
Message-ID: <593922.patch.4d1b3eb35dcd@nixpkgs.nixlore.dev>
In-Reply-To: <593922@nixpkgs.nixlore.dev>
References: <593922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593922/commits/4d1b3eb35dcd839fc13f5f69d2ca809e4df0e842
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-legacy/default.nix         | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llama-index-legacy/default.nix b/pkgs/development/python-modules/llama-index-legacy/default.nix
index 4a9169f7d04e..b5335281333c 100644
--- a/pkgs/development/python-modules/llama-index-legacy/default.nix
+++ b/pkgs/development/python-modules/llama-index-legacy/default.nix
@@ -4,6 +4,8 @@
   fetchPypi,
   llama-index-core,
   poetry-core,
+  openai,
+  pandas,
 }:
 
 buildPythonPackage rec {
@@ -21,7 +23,11 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  dependencies = [ llama-index-core ];
+  dependencies = [
+    llama-index-core
+    openai
+    pandas
+  ];
 
   # Tests are only available in the mono repo
   doCheck = false;
