From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] streamrip: refactor
Date: Sun, 27 Sep 2026 16:45:24 +0000
Message-ID: <567557.patch.0877daa00591@nixpkgs.nixlore.dev>
In-Reply-To: <567557@nixpkgs.nixlore.dev>
References: <567557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567557/commits/0877daa00591ab3d2a19d78f5e0d9cb00f151b7b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use python attribute names
- use writableTmpDirAsHomeHook
- add versionCheckHook
- use substituteinPlace instead of sed
- enable strictDeps
---
 pkgs/by-name/st/streamrip/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/st/streamrip/package.nix b/pkgs/by-name/st/streamrip/package.nix
index 9c9158c1c5fc..a976ba74b0f1 100644
--- a/pkgs/by-name/st/streamrip/package.nix
+++ b/pkgs/by-name/st/streamrip/package.nix
@@ -2,14 +2,17 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-
   ffmpeg,
+  writableTmpDirAsHomeHook,
+  stdenv,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "streamrip";
   version = "2.2.0";
   pyproject = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "nathom";
@@ -22,11 +25,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ./patches/ensure-the-default-config-file-is-writable.patch
   ];
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
     poetry-core
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     aiodns
     aiofiles
     aiohttp
@@ -48,18 +51,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tqdm
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  # versionCheckHook does not work on darwin
+  # the program tries to create its config file located at `~/Library/...`, which for some reason
+  # gets resolved to /var/empty/Library/... despite $HOME being set via writableTmpDirAsHomeHook
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) versionCheckHook;
 
   pythonRelaxDeps = true;
 
   prePatch = ''
-    sed -i 's#"ffmpeg"#"${lib.getBin ffmpeg}/bin/ffmpeg"#g' streamrip/client/downloadable.py
-  '';
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
+    substituteInPlace streamrip/client/downloadable.py \
+      --replace-fail '"ffmpeg"' '"${lib.getExe ffmpeg}"'
   '';
 
   meta = {
