From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cutterPlugins.rz-ghidra: 0.8.0 -> 0.9.0
Date: Sat, 18 Jul 2026 16:45:10 +0000
Message-ID: <543269.patch.b36f050e5b51@nixpkgs.nixlore.dev>
In-Reply-To: <543269@nixpkgs.nixlore.dev>
References: <543269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543269/commits/b36f050e5b516cb695c106f3a0d719d0fb27d97b
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires zlib for the Ghidra decompiler.
---
 pkgs/by-name/ri/rizin/rz-ghidra.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rizin/rz-ghidra.nix b/pkgs/by-name/ri/rizin/rz-ghidra.nix
index b37b81838643..f6386247fbc9 100644
--- a/pkgs/by-name/ri/rizin/rz-ghidra.nix
+++ b/pkgs/by-name/ri/rizin/rz-ghidra.nix
@@ -11,17 +11,18 @@
   enableCutterPlugin ? true,
   cutter,
   qt6,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rz-ghidra";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "rizinorg";
     repo = "rz-ghidra";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uI0EnuHAuyrXYKDijh5Tg/WcQ/5yyZnW3d5MMHZxnqA=";
+    hash = "sha256-R9wPmt2WoK4wlTXb0JUX+0Fk8JQgGagb8vZQmjxLXn8=";
     fetchSubmodules = true;
   };
 
@@ -30,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     pugixml
     rizin
+    zlib
   ]
   ++ lib.optionals enableCutterPlugin [
     cutter
