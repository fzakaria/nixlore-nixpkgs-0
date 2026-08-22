From: "void01n" <aetherlowk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] simplepkg: fix formatting per treefmt
Date: Sat, 22 Aug 2026 00:09:14 +0000
Message-ID: <555243.patch.54185fd564ef@nixpkgs.nixlore.dev>
In-Reply-To: <555243@nixpkgs.nixlore.dev>
References: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243/commits/54185fd564ef489f4355e9877f636528215153cb
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplepkg/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplepkg/package.nix b/pkgs/by-name/si/simplepkg/package.nix
index 9273d5386347..dc634e4ee70e 100644
--- a/pkgs/by-name/si/simplepkg/package.nix
+++ b/pkgs/by-name/si/simplepkg/package.nix
@@ -37,7 +37,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     cp ${pkgWrapper}/bin/pkg $out/bin/pkg
     chmod +x $out/bin/pkg
-    wrapProgram $out/bin/pkg --prefix PATH : ${lib.makeBinPath [ fish nix git sqlite ]}
+    wrapProgram $out/bin/pkg --prefix PATH : ${
+      lib.makeBinPath [
+        fish
+        nix
+        git
+        sqlite
+      ]
+    }
 
     runHook postInstall
   '';
