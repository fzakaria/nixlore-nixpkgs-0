From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.corner: fix arviz import by making HOME writable
Date: Mon, 15 Dec 2025 17:01:50 +0000
Message-ID: <471077.patch.c7df315b052e@nixpkgs.nixlore.dev>
In-Reply-To: <471077@nixpkgs.nixlore.dev>
References: <471077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471077/commits/c7df315b052e410edcc28b921ac652ff103ebb29
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/corner/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/corner/default.nix b/pkgs/development/python-modules/corner/default.nix
index fa6618079ad2..6fb5d809ddf6 100644
--- a/pkgs/development/python-modules/corner/default.nix
+++ b/pkgs/development/python-modules/corner/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 
   # build-system
   hatch-vcs,
@@ -37,6 +38,13 @@ buildPythonPackage rec {
     hash = "sha256-gK2yylteI3VLVJ0p7NB7bR7cirCo2BvFKnYIH3kfyh4=";
   };
 
+  nativeBuildInputs = [
+    # During `pythonImportsCheck`, `corner` imports `arviz` which wants to write a stamp file to the
+    # homedir. It then needs to be writable.
+    # https://github.com/arviz-devs/arviz/commit/4db612908f588d89bb5bfb6b83a08ada3d54fd02
+    writableTmpDirAsHomeHook
+  ];
+
   build-system = [
     hatch-vcs
     hatchling
