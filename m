From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waypaper-engine: clean up
Date: Tue, 03 Nov 2026 10:36:58 +0000
Message-ID: <582632.patch.fd75ff1a3dda@nixpkgs.nixlore.dev>
In-Reply-To: <582632@nixpkgs.nixlore.dev>
References: <582632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582632/commits/fd75ff1a3dda7bfdcdf96701d31ae6fd6789884e
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper-engine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
index db69a389ea7b..846808833c0a 100644
--- a/pkgs/by-name/wa/waypaper-engine/package.nix
+++ b/pkgs/by-name/wa/waypaper-engine/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    makeWrapper ${electron}/bin/electron $out/bin/waypaper-engine \
+    makeWrapper ${lib.getExe electron} $out/bin/waypaper-engine \
       --add-flags $out/libexec/waypaper-engine/apps/desktop/dist-electron/main.js
 
     makeWrapper ${finalAttrs.passthru.backend}/bin/daemon $out/bin/waypaper-daemon \
