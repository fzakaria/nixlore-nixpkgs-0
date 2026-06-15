From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.plover_5: handle PySide6-Essentials exclusion with pythonRemoveDeps
Date: Mon, 15 Jun 2026 21:20:33 +0000
Message-ID: <532085.patch.3002121e4431@nixpkgs.nixlore.dev>
In-Reply-To: <532085@nixpkgs.nixlore.dev>
References: <532085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532085/commits/3002121e4431e52388c21980854e4c12f1d80b1b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da525beb6c40ee2245e7f8acdb6d316082b2a550)
---
 pkgs/development/python-modules/plover/5.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
index 7676abeb0ee2..e6d992c64974 100644
--- a/pkgs/development/python-modules/plover/5.nix
+++ b/pkgs/development/python-modules/plover/5.nix
@@ -53,10 +53,16 @@ buildPythonPackage (finalAttrs: {
   # pythonRelaxDeps seemingly doesn't work here
   postPatch = ''
     sed -i 's/,<77//g' pyproject.toml
-    sed -i /PySide6-Essentials/d pyproject.toml
   '';
 
-  pythonRelaxDeps = [ "xkbcommon" ];
+  pythonRelaxDeps = [
+    "xkbcommon"
+  ];
+
+  pythonRemoveDeps = [
+    # We currently don't have it in Nixpkgs.
+    "PySide6-Essentials"
+  ];
 
   build-system = [
     babel
