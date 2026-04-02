From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmaf: 3.0.0 -> 3.2.0
Date: Thu, 02 Apr 2026 19:40:44 +0000
Message-ID: <506105.patch.90342e5ce367@nixpkgs.nixlore.dev>
In-Reply-To: <506105@nixpkgs.nixlore.dev>
References: <506105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506105/commits/90342e5ce36703847150e7c2840916b8c554ba71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvmaf/package.nix | 6 +++---
 pkgs/by-name/li/libvmaf/xxd.nix     | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libvmaf/package.nix b/pkgs/by-name/li/libvmaf/package.nix
index b3fc10510f58..4b02dd96044a 100644
--- a/pkgs/by-name/li/libvmaf/package.nix
+++ b/pkgs/by-name/li/libvmaf/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvmaf";
-  version = "3.0.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "netflix";
     repo = "vmaf";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-6mwU2so1YM2pyWkJbDHVl443GgWtQazbBv3gTMBq5NA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OeHxconxv3HjCoq7nN2IzXA6pOwUdc3Dcm8gDV41978=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libvmaf";
diff --git a/pkgs/by-name/li/libvmaf/xxd.nix b/pkgs/by-name/li/libvmaf/xxd.nix
index d33517f3a042..54989c948549 100644
--- a/pkgs/by-name/li/libvmaf/xxd.nix
+++ b/pkgs/by-name/li/libvmaf/xxd.nix
@@ -3,8 +3,8 @@
 { writeShellScriptBin }:
 
 writeShellScriptBin "xxd" ''
-  if [ "$1" != "--include" ]; then
-    echo "xxd: only --include mode is supported" >&2
+  if [ "$1" != "-i" ]; then
+    echo "xxd: only -i mode is supported" >&2
     exit 1
   fi
   input="$2"
