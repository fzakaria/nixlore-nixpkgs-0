From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vyper: 0.4.1 -> 0.4.3
Date: Sun, 20 Jul 2025 09:45:24 +0000
Message-ID: <426865.patch.fc397c9cb332@nixpkgs.nixlore.dev>
In-Reply-To: <426865@nixpkgs.nixlore.dev>
References: <426865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426865/commits/fc397c9cb332fc4c4734baf152b5ab19e8891c8a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add immutables dependency.
---
 pkgs/development/compilers/vyper/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
index 011675a1f31b..605f9af249cb 100644
--- a/pkgs/development/compilers/vyper/default.nix
+++ b/pkgs/development/compilers/vyper/default.nix
@@ -6,6 +6,7 @@
   cbor2,
   fetchPypi,
   git,
+  immutables,
   importlib-metadata,
   packaging,
   pycryptodome,
@@ -29,14 +30,14 @@ let
 in
 buildPythonPackage rec {
   pname = "vyper";
-  version = "0.4.1";
+  version = "0.4.3";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-KiGbiVybWtanEjem+30DpuzKqAD6owujJBiEfjUKleM=";
+    hash = "sha256-IqdXNldAHYo7xpDWXWt3QWgABxgJeMOgX5iS2zHV3PU=";
   };
 
   postPatch = ''
@@ -62,6 +63,7 @@ buildPythonPackage rec {
     lark
     asttokens
     cbor2
+    immutables
     importlib-metadata
     packaging
     pycryptodome
