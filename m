From: "Egor Konovalov" <egor.konovalov@vmssoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] anki: fix importing file crash
Date: Mon, 19 Jan 2026 08:37:46 +0000
Message-ID: <481574.patch.ffb185d8f8bf@nixpkgs.nixlore.dev>
In-Reply-To: <481574@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574/commits/ffb185d8f8bfb4206cb88f2b8b974147df29a58d
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index d4880fb4eefa..ba23feae2d8d 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -26,6 +26,8 @@
   yarn-berry_4,
   runCommand,
 
+  wrapGAppsHook3,
+
   swift,
 
   mesa,
@@ -141,6 +143,8 @@ python3Packages.buildPythonApplication rec {
     rustPlatform.cargoSetupHook
     writableTmpDirAsHomeHook
     yarn-berry_4.yarnBerryConfigHook
+
+    wrapGAppsHook3
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin swift;
 
@@ -150,6 +154,8 @@ python3Packages.buildPythonApplication rec {
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
 
+  dontWrapGApps = true;
+
   nativeCheckInputs = with python3Packages; [
     pytest
     mock
@@ -277,6 +283,7 @@ python3Packages.buildPythonApplication rec {
 
   preFixup = ''
     makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
       "''${qtWrapperArgs[@]}"
       --prefix PATH ':' "${lame}/bin:${mpv-unwrapped}/bin"
       --prefix PYTHONPATH ':' "$lib/${python3.sitePackages}"
