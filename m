From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beets: fix build with structuredAttrs
Date: Fri, 16 Oct 2026 12:19:39 +0000
Message-ID: <574819.patch.e2f165f79632@nixpkgs.nixlore.dev>
In-Reply-To: <574819@nixpkgs.nixlore.dev>
References: <574819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574819/commits/e2f165f796320ff9c587e712ebe425a724cfb85c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python packages are build with structuredAttrs by default now, so
makeWrapperArgs becomes a native bash array.
---
 pkgs/development/python-modules/beets/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index c3b864737380..1fd7d852811d 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -174,9 +174,18 @@ buildPythonPackage (finalAttrs: {
   '';
 
   makeWrapperArgs = [
-    "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\""
-    "--set GST_PLUGIN_SYSTEM_PATH_1_0 \"$GST_PLUGIN_SYSTEM_PATH_1_0\""
-    "--prefix PATH : ${lib.makeBinPath finalAttrs.finalPackage.passthru.plugins.wrapperBins}"
+    "--set"
+    "GI_TYPELIB_PATH"
+    "$GI_TYPELIB_PATH"
+
+    "--set"
+    "GST_PLUGIN_SYSTEM_PATH_1_0"
+    "$GST_PLUGIN_SYSTEM_PATH_1_0"
+
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath finalAttrs.finalPackage.passthru.plugins.wrapperBins)
   ];
 
   nativeCheckInputs = [
