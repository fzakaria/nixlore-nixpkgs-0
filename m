From: "screwys" <screwygit@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rufin: run xtask on the build platform
Date: Tue, 11 Aug 2026 11:36:50 +0000
Message-ID: <551447.patch.9a304a688548@nixpkgs.nixlore.dev>
In-Reply-To: <551447@nixpkgs.nixlore.dev>
References: <551447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551447/commits/9a304a688548d63c4ed7eb7f8d276128970d82df
X-GitHub-Login: screwys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index aa398a8fc433..e2d13cc877aa 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
   cacert,
@@ -52,8 +53,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [
     "-p"
     "rufin"
-    "-p"
-    "xtask"
   ];
 
   doCheck = false;
@@ -62,12 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook preInstall
 
     rufin_binary="$(find target -type f -path "*/$cargoBuildType/rufin" -perm -0100 -print -quit)"
-    xtask_binary="$(find target -type f -path "*/$cargoBuildType/xtask" -perm -0100 -print -quit)"
-    if [ -z "$rufin_binary" ] || [ -z "$xtask_binary" ]; then
-      echo "The Rufin or xtask build output is missing." >&2
-      exit 1
-    fi
-    "$xtask_binary" install linux \
+    cargo run -p xtask --target ${stdenv.buildPlatform.rust.rustcTarget} -- install linux \
       --binary "$rufin_binary" \
       --destdir "$out" \
       --prefix /
