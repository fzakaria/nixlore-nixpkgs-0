From: "millia ampora" <198710911+dappermint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: fix app launch on nix-darwin
Date: Wed, 28 Oct 2026 05:53:03 +0000
Message-ID: <579937.patch.36dc6a5bc4df@nixpkgs.nixlore.dev>
In-Reply-To: <579937@nixpkgs.nixlore.dev>
References: <579937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579937/commits/36dc6a5bc4df1031760f51b5c03207fdc50c7f0b
X-GitHub-Login: dappermint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index d89c335cb8c2..3320e35ecb07 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -178,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     mkdir -p "$out/bin"
-    ln -s "${pkg_path}/ghidraRun" "$out/bin/ghidra"
+    makeWrapper "${pkg_path}/ghidraRun" "$out/bin/ghidra"
     for bin in ${pkg_path}/support/*; do
       if [[ -x $bin ]]; then
         ln -s "$bin" "$out/bin/ghidra-$(basename $bin)"
