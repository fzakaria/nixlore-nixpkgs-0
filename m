From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-slvs: add patch for CMake 4
Date: Sat, 31 Jan 2026 18:45:05 +0000
Message-ID: <485687.patch.4be0a32c68ef@nixpkgs.nixlore.dev>
In-Reply-To: <485687@nixpkgs.nixlore.dev>
References: <485687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485687/commits/4be0a32c68efdd572de879e718cbe633c6c578a6
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-slvs/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/py-slvs/default.nix b/pkgs/development/python-modules/py-slvs/default.nix
index 5f68487a879a..db3adcdb2a43 100644
--- a/pkgs/development/python-modules/py-slvs/default.nix
+++ b/pkgs/development/python-modules/py-slvs/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   swig,
   cmake,
   ninja,
@@ -19,6 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-U6T/aXy0JTC1ptL5oBmch0ytSPmIkRA8XOi31NpArnI=";
   };
 
+  patches = [
+    # https://github.com/realthunder/slvs_py/pull/11
+    (fetchpatch {
+      name = "cmake-4.patch";
+      url = "https://github.com/realthunder/slvs_py/compare/ab95814...ad0e1f7.patch";
+      hash = "sha256-LqDDx7uWq5VOkbE/aRu1JAau/DVfr40KK+L8PbBeGoU=";
+    })
+  ];
+
   pyproject = true;
 
   nativeBuildInputs = [
