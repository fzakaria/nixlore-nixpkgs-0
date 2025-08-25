From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] python3Packages.llama-index-readers-llama-parse: fix build by setting hatchling as build-system
Date: Mon, 25 Aug 2025 03:06:46 +0000
Message-ID: <436656.patch.771b8d35e872@nixpkgs.nixlore.dev>
In-Reply-To: <436656@nixpkgs.nixlore.dev>
References: <436656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436656/commits/771b8d35e8725827dbe227019522223265084d5a
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-readers-llama-parse/default.nix             | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-llama-parse/default.nix b/pkgs/development/python-modules/llama-index-readers-llama-parse/default.nix
index 9b415779ee92..3b0d41172897 100644
--- a/pkgs/development/python-modules/llama-index-readers-llama-parse/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-llama-parse/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   llama-index-core,
   llama-parse,
-  poetry-core,
+  hatchling,
   pythonOlder,
 }:
 
@@ -23,9 +23,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "llama-parse" ];
 
-  nativeBuildInputs = [
-    poetry-core
-  ];
+  build-system = [ hatchling ];
 
   propagatedBuildInputs = [
     llama-parse
