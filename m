From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: replace misuses of lib.optional with lib.optionalString
Date: Sat, 08 Aug 2026 01:18:38 +0000
Message-ID: <550359.patch.a08c7e290dfe@nixpkgs.nixlore.dev>
In-Reply-To: <550359@nixpkgs.nixlore.dev>
References: <550359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550359/commits/a08c7e290dfee5bc8623192615d8c975186386aa
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 61c40a95ffe3..032c1b316114 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -104,11 +104,11 @@ stdenv'.mkDerivation (finalAttrs: {
 
   doCheck = (stdenv.hostPlatform == stdenv.buildPlatform) && stdenv.hostPlatform.libc != "musl";
   preCheck =
-    lib.optional stdenv.hostPlatform.isDarwin ''
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
       export DYLD_LIBRARY_PATH="$PWD/.libs:$DYLD_LIBRARY_PATH"
     ''
     # cyg prefix doesn't work for python modules
-    ++ lib.optional (stdenv.hostPlatform.isCygwin && pythonSupport) ''
+    + lib.optionalString (stdenv.hostPlatform.isCygwin && pythonSupport) ''
       ln -s cygxml2mod.dll python/.libs/libxml2mod.dll
     '';
 
