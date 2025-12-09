From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] loupe: apply glycin3OptionalUsrPatch
Date: Tue, 09 Dec 2025 21:15:56 +0000
Message-ID: <469403.patch.43cba012fcde@nixpkgs.nixlore.dev>
In-Reply-To: <469403@nixpkgs.nixlore.dev>
References: <469403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469403/commits/43cba012fcdeb520cb60d792470e9c9e3110ac98
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loupe/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lo/loupe/package.nix b/pkgs/by-name/lo/loupe/package.nix
index 38a902de5a81..85aab97d4474 100644
--- a/pkgs/by-name/lo/loupe/package.nix
+++ b/pkgs/by-name/lo/loupe/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     # We should eventually use a cargo vendor patch hook instead
     pushd ../$(stripHash $cargoDeps)/glycin-3.*
       patch -p3 < ${libglycin.passthru.glycin3PathsPatch}
+      patch -p3 < ${libglycin.passthru.glycin3OptionalUsrPatch}
     popd
   '';
 
