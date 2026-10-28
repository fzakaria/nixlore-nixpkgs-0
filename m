From: "millia ampora" <198710911+dappermint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: fix app launch on nix-darwin
Date: Wed, 28 Oct 2026 05:53:03 +0000
Message-ID: <579937.patch.1cd36e2bc80b@nixpkgs.nixlore.dev>
In-Reply-To: <579937@nixpkgs.nixlore.dev>
References: <579937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579937/commits/1cd36e2bc80bbed3fc08362c043f6af39462b3b8
X-GitHub-Login: dappermint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028055303.pwtZJniKm_I2G2_xYhy6Z9s8922wYIrKb1CUo9T0NbU@z>

---
 pkgs/by-name/gh/ghidra/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghidra/package.nix b/pkgs/by-name/gh/ghidra/package.nix
index 0b3842acff1a..1f0d25857656 100644
--- a/pkgs/by-name/gh/ghidra/package.nix
+++ b/pkgs/by-name/gh/ghidra/package.nix
@@ -190,7 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     mkdir -p "$out/bin"
-    ln -s "${pkg_path}/ghidraRun" "$out/bin/ghidra"
+    makeWrapper "${pkg_path}/ghidraRun" "$out/bin/ghidra"
     for bin in ${pkg_path}/support/*; do
       if [[ -x $bin ]]; then
         ln -s "$bin" "$out/bin/ghidra-$(basename $bin)"
