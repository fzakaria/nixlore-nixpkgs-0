From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] jank: fix to runHook postCheck after popd
Date: Sat, 18 Jul 2026 04:18:17 +0000
Message-ID: <543118.patch.b71e203f96e2@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/b71e203f96e26e524e21d9191d042b62a2381e93
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/ja/jank/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index 6f0d34924aa2..e810409cdecf 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -107,6 +107,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     pushd ..
     ./build/jank-test
     popd
+    runHook postCheck
   '';
 
   meta = with lib; {
