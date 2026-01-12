From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: add missing `in` keyword in for loop
Date: Mon, 12 Jan 2026 12:56:14 +0000
Message-ID: <479336.patch.18f09a7640f8@nixpkgs.nixlore.dev>
In-Reply-To: <479336@nixpkgs.nixlore.dev>
References: <479336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479336/commits/18f09a7640f8a9f3aa2096a8c41608fcf35ba385
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/478986
---
 pkgs/tools/security/ghidra/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index f019194e0b6f..f620fdfcc18b 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -179,7 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     mkdir -p "$out/bin"
     ln -s "${pkg_path}/ghidraRun" "$out/bin/ghidra"
-    for bin ${pkg_path}/support/*; do
+    for bin in ${pkg_path}/support/*; do
       if [[ -x $bin ]]; then
         ln -s "$bin" "$out/bin/ghidra-$(basename $bin)"
       fi
