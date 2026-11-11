From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] python3Packages.llm-venice: 0.9.0 -> 0.9.1
Date: Wed, 11 Nov 2026 00:14:16 +0000
Message-ID: <586490.patch.831687803c54@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/831687803c5434ae6f4d78685ba7132692168c85
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-venice/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llm-venice/default.nix b/pkgs/development/python-modules/llm-venice/default.nix
index 2253ba38b4ac..298a46ef16f8 100644
--- a/pkgs/development/python-modules/llm-venice/default.nix
+++ b/pkgs/development/python-modules/llm-venice/default.nix
@@ -3,25 +3,29 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  httpx2,
   llm,
   llm-venice,
 }:
 
 buildPythonPackage rec {
   pname = "llm-venice";
-  version = "0.9.0";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ar-jan";
     repo = "llm-venice";
     tag = version;
-    hash = "sha256-jshOfbZUccmK6sRCDTzkE7tOKX2ILue93Jp2GFoGTxY=";
+    hash = "sha256-7tkPmp/+A4cDouHMSY9AzemXB+jwOW3FwL0OsD/mZl8=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ llm ];
+  dependencies = [
+    httpx2
+    llm
+  ];
 
   # Reaches out to the real API
   doCheck = false;
