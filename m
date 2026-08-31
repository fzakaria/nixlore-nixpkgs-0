From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] pi-coding-agent: fail when bun assets are missing
Date: Mon, 31 Aug 2026 21:46:42 +0000
Message-ID: <558575.patch.60bd045d92c5@nixpkgs.nixlore.dev>
In-Reply-To: <558575@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575/commits/60bd045d92c59f3f72b1a9ac7c673ad7e3c96ef4
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 30667b7122bc..510654fe75c4 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -115,9 +115,9 @@ buildNpmPackage (finalAttrs: {
     # bun binary needs package.json next to PI_PACKAGE_DIR for VERSION
     mkdir -p $out/share/pi
     cp packages/coding-agent/package.json $out/share/pi/package.json
-    cp -r packages/coding-agent/dist/modes/interactive/theme $out/share/pi/theme 2>/dev/null || true
-    cp -r packages/coding-agent/dist/modes/interactive/assets $out/share/pi/assets 2>/dev/null || true
-    cp -r packages/coding-agent/dist/core/export-html $out/share/pi/export-html 2>/dev/null || true
+    cp -r packages/coding-agent/dist/modes/interactive/theme $out/share/pi/theme
+    cp -r packages/coding-agent/dist/modes/interactive/assets $out/share/pi/assets
+    cp -r packages/coding-agent/dist/core/export-html $out/share/pi/export-html
   '';
 
   postFixup = ''
