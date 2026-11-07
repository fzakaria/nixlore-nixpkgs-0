From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: fix source hash
Date: Sat, 07 Nov 2026 22:12:44 +0000
Message-ID: <584718.patch.38faeadcb2e4@nixpkgs.nixlore.dev>
In-Reply-To: <584718@nixpkgs.nixlore.dev>
References: <584718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584718/commits/38faeadcb2e4716c968fd6498db2cc0028ab3cd5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the package fails as https://hydra.nixos.org/build/352366601:

```
error: hash mismatch in fixed-output derivation '/nix/store/h452rrj0a9cac8mq5ma8h2686vs43ybn-source.drv':
         specified: sha256-SJ9axFIW3T8PykPnN6Itvxl6tkXKfrmbF880TtpcOVg=
            got:    sha256-DZYSBLATbJSKIx3ZqR7K7H/zfVqrJLn/vFSN0Y64/xg=
```

ZHF: #584347
---
 pkgs/by-name/fc/fceux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index dfb6f719d48c..260afefbe16f 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "TASEmulators";
     repo = "fceux";
     rev = "fceux-${finalAttrs.version}";
-    hash = "sha256-SJ9axFIW3T8PykPnN6Itvxl6tkXKfrmbF880TtpcOVg=";
+    hash = "sha256-DZYSBLATbJSKIx3ZqR7K7H/zfVqrJLn/vFSN0Y64/xg=";
   };
 
   nativeBuildInputs = [
