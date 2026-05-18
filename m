From: "Jeffrey Fonseca" <43561042+moonpiedumplings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestion from @FliegendeWurst
Date: Mon, 18 May 2026 20:41:53 +0000
Message-ID: <521713.patch.6379f8b2609f@nixpkgs.nixlore.dev>
In-Reply-To: <521713@nixpkgs.nixlore.dev>
References: <521713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521713/commits/6379f8b2609f311fd1fbac2c6f8421750fc990e2
X-GitHub-Login: moonpiedumplings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better way to do it.

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/qu/quarto/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index 455c1100ee3f..dc9e2a32dfe9 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir bin/tools/aarch64
     mkdir bin/tools/x86_64
 
-    ln -s ${lib.makeBinPath [ pandoc ]}/pandoc bin/tools/x86_64/pandoc
+    ln -s ${lib.getExe pandoc} bin/tools/x86_64/pandoc
     ln -s ${lib.makeBinPath [ pandoc ]}/pandoc bin/tools/aarch64/pandoc
 
 
