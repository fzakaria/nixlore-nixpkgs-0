From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] protontricks: fix build under structuredAttrs
Date: Thu, 08 Oct 2026 18:10:12 +0000
Message-ID: <571813.patch.cb59bcb36acd@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/cb59bcb36acde27b04bbe6e36d4dafb16565db43
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protontricks/package.nix | 25 +++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/protontricks/package.nix b/pkgs/by-name/pr/protontricks/package.nix
index fdd8383fe85f..7c56133cf359 100644
--- a/pkgs/by-name/pr/protontricks/package.nix
+++ b/pkgs/by-name/pr/protontricks/package.nix
@@ -61,16 +61,23 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        winetricks
-        yad
-      ]
-    }"
-    # Steam Runtime does not work outside of steam-run, so don't use it
-    "--set STEAM_RUNTIME 0"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      winetricks
+      yad
+    ]) # Steam Runtime does not work outside of steam-run, so don't use it
+
+    "--set"
+    "STEAM_RUNTIME"
+    "0"
   ]
-  ++ lib.optional (extraCompatPaths != "") "--set STEAM_EXTRA_COMPAT_TOOLS_PATHS ${extraCompatPaths}";
+  ++ lib.optionals (extraCompatPaths != "") [
+    "--set"
+    "STEAM_EXTRA_COMPAT_TOOLS_PATHS"
+    extraCompatPaths
+  ];
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
