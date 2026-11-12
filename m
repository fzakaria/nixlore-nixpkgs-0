From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liberasurecode: fix loading backends on darwin
Date: Thu, 12 Nov 2026 09:32:32 +0000
Message-ID: <587085.patch.48c8542c8ba7@nixpkgs.nixlore.dev>
In-Reply-To: <587085@nixpkgs.nixlore.dev>
References: <587085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587085/commits/48c8542c8ba7c9c445b7ff72366b856a7e0e249b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dyld doesn't search $out/lib for the backends loaded with dlopen(), so
they were all reported as missing on darwin, and breaking pyeclib tests.

Hydra: https://hydra.nixos.org/build/352480086
ZHF: #584347
---
 pkgs/by-name/li/liberasurecode/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/liberasurecode/package.nix b/pkgs/by-name/li/liberasurecode/package.nix
index 20d90cecd028..f5f1c3d08c0a 100644
--- a/pkgs/by-name/li/liberasurecode/package.nix
+++ b/pkgs/by-name/li/liberasurecode/package.nix
@@ -35,6 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace Makefile.am src/Makefile.am \
       --replace-fail "-Werror" ""
+
+    # dyld doesn't search $out/lib for dlopen(), use absolute paths for macOS backends
+    substituteInPlace src/backends/null/null.c --replace-fail \
+      '"libnullcode" LIBERASURECODE_SO_SUFFIX ".dylib"' \
+      "\"$out/lib/libnullcode\" LIBERASURECODE_SO_SUFFIX \".dylib\""
+    substituteInPlace src/backends/rs_vand/liberasurecode_rs_vand.c --replace-fail \
+      '"liberasurecode_rs_vand" LIBERASURECODE_SO_SUFFIX ".dylib"' \
+      "\"$out/lib/liberasurecode_rs_vand\" LIBERASURECODE_SO_SUFFIX \".dylib\""
+    substituteInPlace src/backends/xor/flat_xor_hd.c --replace-fail \
+      '"libXorcode" LIBERASURECODE_SO_SUFFIX ".dylib"' \
+      "\"$out/lib/libXorcode\" LIBERASURECODE_SO_SUFFIX \".dylib\""
   '';
 
   nativeBuildInputs = [
