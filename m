From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] pkgs/fetchzip: move constant build inputs to higher scope
Date: Mon, 16 Nov 2026 14:53:05 +0000
Message-ID: <589054.patch.3445ce0d6fc6@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/3445ce0d6fc622cca4a0eac878b33e58360a0545
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 3e32ede2fd11..309f5e99ac74 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -16,6 +16,10 @@
 
 let
   inherit (lib) head optionals warn;
+  unzipBuildInputs = [
+    unzip
+    glibcLocalesUtf8
+  ];
 in
 
 lib.extendMkDerivation {
@@ -72,12 +76,7 @@ lib.extendMkDerivation {
       # Have to pull in glibcLocalesUtf8 for unzip in setup-hook.sh to handle
       # UTF-8 aware locale:
       #   https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146617263
-      nativeBuildInputs =
-        optionals withUnzip [
-          unzip
-          glibcLocalesUtf8
-        ]
-        ++ nativeBuildInputs;
+      nativeBuildInputs = optionals withUnzip unzipBuildInputs ++ nativeBuildInputs;
 
       postFetch = ''
         unpackDir="$TMPDIR/unpack"
