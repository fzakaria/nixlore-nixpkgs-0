From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: fix build
Date: Sat, 07 Nov 2026 22:04:31 +0000
Message-ID: <584713.patch.88f44a6257e0@nixpkgs.nixlore.dev>
In-Reply-To: <584713@nixpkgs.nixlore.dev>
References: <584713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584713/commits/88f44a6257e0b55f85d9ea924a58071d4ff56e55
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index d983fb608de0..7b9296368ca1 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -9,6 +9,9 @@
   lame,
   mpv-unwrapped,
   ninja,
+  pkg-config,
+  sqlite,
+  zstd,
   callPackage,
   nixosTests,
   nodejs,
@@ -93,6 +96,7 @@ let
       referencing
       rpds-py
       soupsieve
+      tomlkit
       urllib3
       werkzeug
     ]
@@ -182,6 +186,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     installShellFiles
     jq
     ninja
+    pkg-config
     nodejs
     python.pkgs.mypy-protobuf
     qt6.wrapQtAppsHook
@@ -196,6 +201,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isLinux wrapGAppsHook3;
 
   buildInputs = [
+    sqlite
+    zstd
     qt6.qtbase
     qt6.qtmultimedia
     qt6.qtsvg
