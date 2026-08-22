From: "void01n" <aetherlowk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] simplepkg: wrap PATH with nix, git, sqlite (runtime deps, not just fish)
Date: Sat, 22 Aug 2026 00:09:13 +0000
Message-ID: <555243.patch.5a9aad6cba03@nixpkgs.nixlore.dev>
In-Reply-To: <555243@nixpkgs.nixlore.dev>
References: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243/commits/5a9aad6cba03065bdd699b23a1492b635c8854b1
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplepkg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplepkg/package.nix b/pkgs/by-name/si/simplepkg/package.nix
index e76c838780a4..9273d5386347 100644
--- a/pkgs/by-name/si/simplepkg/package.nix
+++ b/pkgs/by-name/si/simplepkg/package.nix
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     cp ${pkgWrapper}/bin/pkg $out/bin/pkg
     chmod +x $out/bin/pkg
-    wrapProgram $out/bin/pkg --prefix PATH : ${lib.makeBinPath [ fish ]}
+    wrapProgram $out/bin/pkg --prefix PATH : ${lib.makeBinPath [ fish nix git sqlite ]}
 
     runHook postInstall
   '';
