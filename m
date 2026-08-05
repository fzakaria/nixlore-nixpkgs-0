From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.evohome-async: 1.2.0 -> 2.0.1
Date: Wed, 05 Aug 2026 17:37:21 +0000
Message-ID: <549606.patch.6ed0112c7a55@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/6ed0112c7a55e4bf2bb76286998d2764f2f6203f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zxdavb/evohome-async/releases/tag/v2.0.1
---
 .../python-modules/evohome-async/default.nix           | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/evohome-async/default.nix b/pkgs/development/python-modules/evohome-async/default.nix
index 2a00401bad30..7ca22935c9a5 100644
--- a/pkgs/development/python-modules/evohome-async/default.nix
+++ b/pkgs/development/python-modules/evohome-async/default.nix
@@ -9,6 +9,7 @@
   debugpy,
   fetchFromGitHub,
   hatchling,
+  hatch-vcs,
   keyring,
   pytest-asyncio,
   pytest-freezer,
@@ -20,17 +21,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "evohome-async";
-  version = "1.2.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = "evohome-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CbC5ms3YcNB6n5UmCHfHKTtyJau68m8QZ5UwRyiR9MM=";
+    hash = "sha256-6J61wNwNg87dFFxvvh0aFNJp3g9BzAcOmwTIZFOBvkM=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   dependencies = [
     aiohttp
