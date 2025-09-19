From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yap: fix updateScript
Date: Fri, 19 Sep 2025 13:30:49 +0000
Message-ID: <444349.patch.81e21c870554@nixpkgs.nixlore.dev>
In-Reply-To: <444349@nixpkgs.nixlore.dev>
References: <444349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444349/commits/81e21c8705544d0a3c7c93eebbfebb6b547a8dfe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yap/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yap/package.nix b/pkgs/by-name/ya/yap/package.nix
index eed356f397ab..5a26f327bcb4 100644
--- a/pkgs/by-name/ya/yap/package.nix
+++ b/pkgs/by-name/ya/yap/package.nix
@@ -9,7 +9,9 @@
   gmp,
   zlib,
   librdf_raptor2,
-  nix-update-script,
+  writeShellScript,
+  nix-update,
+  common-updater-scripts,
 }:
 
 stdenv.mkDerivation {
@@ -50,7 +52,13 @@ stdenv.mkDerivation {
   #     libYap.a(pl-buffer.o):/build/yap-6.3.3/H/pl-yap.h:230: first defined here
   env.NIX_CFLAGS_COMPILE = "-fpermissive -fcommon";
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = writeShellScript "update-yap" ''
+    ${lib.getExe nix-update} yap --version=branch
+    version=$(nix eval --raw --file . yap.version)
+    src=$(nix eval --raw --file . yap.src)
+    latestVersion=$(grep -E '^[[:space:]]*set\(YAP_(MAJOR|MINOR|PATCH)_VERSION' "$src"/CMakeLists.txt | sed -E 's/.* ([0-9]+).*/\1/' | paste -sd.)
+    ${lib.getExe' common-updater-scripts "update-source-version"} yap ''${latestVersion}-''${version#*-} --ignore-same-hash
+  '';
 
   meta = {
     # linux 32 bit build fails.
