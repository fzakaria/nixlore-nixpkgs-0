From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/30] learn6502: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:39 +0000
Message-ID: <591897.patch.929f951f8831@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/929f951f8831b8c5c474fa13b025d7c221f8cdbe
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/le/learn6502/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/learn6502/package.nix b/pkgs/by-name/le/learn6502/package.nix
index 4131bb10d0b5..2edf1a5aa153 100644
--- a/pkgs/by-name/le/learn6502/package.nix
+++ b/pkgs/by-name/le/learn6502/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     pushd $WORKDIR
     ${lib.getExe yarn-berry.yarn-berry-fetcher} missing-hashes yarn.lock >$missingHashes
     popd
-    ${lib.getExe nix-update} learn6502 --version skip
+    ${lib.getExe nix-update} learn6502 --version skip --no-src
   '';
 
   meta = {
