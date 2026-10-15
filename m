From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7zip-zstd: inherit _7zz setupHook
Date: Thu, 15 Oct 2026 15:20:29 +0000
Message-ID: <574502.patch.822afcf3033c@nixpkgs.nixlore.dev>
In-Reply-To: <574502@nixpkgs.nixlore.dev>
References: <574502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574502/commits/822afcf3033ca894b291e26e82a61a91296ff60f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7zip-zstd/package.nix   |  3 ++-
 pkgs/by-name/_7/_7zip-zstd/setup-hook.sh | 12 ------------
 2 files changed, 2 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/by-name/_7/_7zip-zstd/setup-hook.sh

diff --git a/pkgs/by-name/_7/_7zip-zstd/package.nix b/pkgs/by-name/_7/_7zip-zstd/package.nix
index e84cc739cc27..c4af95b5d3b3 100644
--- a/pkgs/by-name/_7/_7zip-zstd/package.nix
+++ b/pkgs/by-name/_7/_7zip-zstd/package.nix
@@ -12,11 +12,13 @@
     && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isWindows),
   _experimental-update-script-combinators,
   nix-update-script,
+  _7zz,
   enableUnfree ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "7zip-zstd";
   version = "26.02-v1.5.7-R2";
+  inherit (_7zz) setupHook;
 
   src = fetchFromGitHub {
     owner = "mcmilk";
@@ -141,7 +143,6 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
-  setupHook = ./setup-hook.sh;
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script {
       attrPath = "_7zip-zstd";
diff --git a/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh b/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh
deleted file mode 100644
index e1cf7538966b..000000000000
--- a/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-unpackCmdHooks+=(_try7zip)
-unpackCmdHooks+=(_tryUnpackDmg)
-
-_try7zip() {
-  if ! [[ $curSrc =~ \.7z$ ]]; then return 1; fi
-  7z x -snld "$curSrc"
-}
-
-_tryUnpackDmg() {
-  if ! [[ $curSrc =~ \.dmg$ ]]; then return 1; fi
-  7z x -sns- -snld "$curSrc"
-}
