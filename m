From: "Jonathan Stacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sprite: add meta.sourceProvenance
Date: Tue, 20 Oct 2026 05:54:00 +0000
Message-ID: <576253.patch.c1d8647d88a8@nixpkgs.nixlore.dev>
In-Reply-To: <576253@nixpkgs.nixlore.dev>
References: <576253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576253/commits/c1d8647d88a8df96aec80123ca7d696e52f896c7
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package installs the upstream prebuilt standalone binary,
so mark its provenance as binaryNativeCode.

Signed-off-by: Jonathan Stacks <jonstacks@users.noreply.github.com>
---
 pkgs/by-name/sp/sprite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/sprite/package.nix b/pkgs/by-name/sp/sprite/package.nix
index 0bd176347f0e..7c44942b9198 100644
--- a/pkgs/by-name/sp/sprite/package.nix
+++ b/pkgs/by-name/sp/sprite/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command Line Interactive for sprites, stateful sandbox environments with checkpoint & restore";
     homepage = "https://sprites.dev";
     license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     mainProgram = "sprite";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ drawbu ];
