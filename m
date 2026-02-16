From: "caverav" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] igf: make wrapper generation treefmt-safe
Date: Mon, 16 Feb 2026 14:09:56 +0000
Message-ID: <491052.patch.c8ffad709782@nixpkgs.nixlore.dev>
In-Reply-To: <491052@nixpkgs.nixlore.dev>
References: <491052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491052/commits/c8ffad709782eaa33db3cd39af92cf49c5d0981e
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ig/igf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ig/igf/package.nix b/pkgs/by-name/ig/igf/package.nix
index bac26b8e8c6d..f336049e7d25 100644
--- a/pkgs/by-name/ig/igf/package.nix
+++ b/pkgs/by-name/ig/igf/package.nix
@@ -106,10 +106,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r ${fridaNodePrebuilds}/frida16/build "$packageOut/node_modules/frida16/"
 
     mkdir -p "$out/bin"
-    cat > "$out/bin/igf" <<EOF
-#!${stdenvNoCC.shell}
-exec ${lib.getExe bun} "$packageOut/dist/index.mjs" "\$@"
-EOF
+    printf '%s\n' \
+      "#!${stdenvNoCC.shell}" \
+      "exec ${lib.getExe bun} \"$packageOut/dist/index.mjs\" \"\$@\"" \
+      > "$out/bin/igf"
     chmod +x "$out/bin/igf"
 
     runHook postInstall
