From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] luanti: add knownVulnerabilities affecting versions >= 5.0.0 < 5.15.2
Date: Wed, 27 Aug 2025 08:49:42 +0000
Message-ID: <437452.patch.c0e1ef86a3c0@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/c0e1ef86a3c02429afdc41dc8e5a420a4f159a6b
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Fixed in master with #510495 d44d5d525247db33d2a8cd744f5360913709db46
---
 pkgs/by-name/lu/luanti/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
index 2d162b616316..9d55465d4142 100644
--- a/pkgs/by-name/lu/luanti/package.nix
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -155,5 +155,9 @@ stdenv.mkDerivation (finalAttrs: {
       jk
     ];
     mainProgram = if buildClient then "luanti" else "luantiserver";
+    knownVulnerabilities = [
+      "GHSA-22c4-238c-m5j4: HTTP API and insecure environment access control bypass"
+      "GHSA-g596-mf82-w8c3: Mod security sandbox escape"
+    ];
   };
 })
