From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shira: enable __structuredAttrs
Date: Mon, 17 Aug 2026 19:38:28 +0000
Message-ID: <553696.patch.2fabfbdeb3c4@nixpkgs.nixlore.dev>
In-Reply-To: <553696@nixpkgs.nixlore.dev>
References: <553696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553696/commits/2fabfbdeb3c45de4c7b2b69e604d2978bec1b017
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shira/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
index 080bc689f4da..7de856149e98 100644
--- a/pkgs/by-name/sh/shira/package.nix
+++ b/pkgs/by-name/sh/shira/package.nix
@@ -10,6 +10,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.8.5";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "KraXen72";
     repo = "shira";
@@ -40,11 +42,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        ffmpeg
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [
+      ffmpeg
+    ]}"
   ];
 
   meta = {
