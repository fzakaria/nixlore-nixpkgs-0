From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] nengo-gui: 0.4.9 -> 0.6.0
Date: Sun, 06 Dec 2026 17:28:52 +0000
Message-ID: <598381.patch.05befbb9c2ee@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/05befbb9c2ee77927d59250c8ee05f7bace750f6
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed in https://nfd.1l.is/?selected=nengo-gui
ZHF: #584347
---
 pkgs/by-name/ne/nengo-gui/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
index c002e77f4f6f..23df9e71936c 100644
--- a/pkgs/by-name/ne/nengo-gui/package.nix
+++ b/pkgs/by-name/ne/nengo-gui/package.nix
@@ -6,19 +6,22 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "nengo-gui";
-  version = "0.4.9";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nengo";
     repo = "nengo-gui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aBi4roe9pqPmpbW5zrbDoIvyH5mTKgIzL2O5j1+VBMY=";
+    hash = "sha256-nm5rHXKTzVxrhEJ/ajEFC7yMzYicn+5ubeB2fHhoLys=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3Packages; [ nengo ];
+  dependencies = with python3Packages; [
+    nengo
+    jedi
+  ];
 
   # checks req missing:
   #   pyimgur
