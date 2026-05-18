From: "moonpiedumplings" <jeff.fonseca777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] quarto: fix https://github.com/NixOS/nixpkgs/issues/256074
Date: Mon, 18 May 2026 20:41:52 +0000
Message-ID: <521713.patch.ec346d68043c@nixpkgs.nixlore.dev>
In-Reply-To: <521713@nixpkgs.nixlore.dev>
References: <521713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521713/commits/ec346d68043ce404d478e3bf2e257e9a33bf5edb
X-GitHub-Login: moonpiedumplings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarto/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index f7d808b2cd30..455c1100ee3f 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -74,7 +74,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/bin $out/share
 
-    rm -r bin/tools
+    rm -r bin/tools/*
+
+    mkdir bin/tools/aarch64
+    mkdir bin/tools/x86_64
+
+    ln -s ${lib.makeBinPath [ pandoc ]}/pandoc bin/tools/x86_64/pandoc
+    ln -s ${lib.makeBinPath [ pandoc ]}/pandoc bin/tools/aarch64/pandoc
+
 
     mv bin/* $out/bin
     mv share/* $out/share
