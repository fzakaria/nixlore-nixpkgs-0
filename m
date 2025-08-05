From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cryptop: use callPackage
Date: Tue, 05 Aug 2025 04:11:09 +0000
Message-ID: <431084.patch.fbe4cf6ae3e4@nixpkgs.nixlore.dev>
In-Reply-To: <431084@nixpkgs.nixlore.dev>
References: <431084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431084/commits/fbe4cf6ae3e4436a061319d5b8b407c7660eba05
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/cryptop/default.nix | 10 +++-------
 pkgs/top-level/all-packages.nix                   |  2 +-
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/blockchains/cryptop/default.nix b/pkgs/applications/blockchains/cryptop/default.nix
index c4689d82f4ca..3537243de857 100644
--- a/pkgs/applications/blockchains/cryptop/default.nix
+++ b/pkgs/applications/blockchains/cryptop/default.nix
@@ -1,13 +1,9 @@
 {
   lib,
-  buildPythonApplication,
+  python3Packages,
   fetchPypi,
-  requests,
-  requests-cache,
-  setuptools,
 }:
-
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "cryptop";
   version = "0.2.0";
   format = "setuptools";
@@ -17,7 +13,7 @@ buildPythonApplication rec {
     sha256 = "0akrrz735vjfrm78plwyg84vabj0x3qficq9xxmy9kr40fhdkzpb";
   };
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3Packages; [
     setuptools
     requests
     requests-cache
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a2b319170a0..6611e9b75612 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14237,7 +14237,7 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  cryptop = python3.pkgs.callPackage ../applications/blockchains/cryptop { };
+  cryptop = callPackage ../applications/blockchains/cryptop { };
 
   elements = libsForQt5.callPackage ../applications/blockchains/elements {
     withGui = true;
