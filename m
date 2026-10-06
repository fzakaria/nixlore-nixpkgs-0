From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: fix darwin build issue
Date: Tue, 06 Oct 2026 08:31:08 +0000
Message-ID: <570808.patch.5d4eba81eaac@nixpkgs.nixlore.dev>
In-Reply-To: <570808@nixpkgs.nixlore.dev>
References: <570808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570808/commits/5d4eba81eaac409813aca2d7aabd863ea8751656
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes a halloy darwin build issue, because
squidowl/halloy#2295 moved the location of the Info.plist file, making a
change on darwin necessary.

Without it, the installation phase fails due to missing files.
---
 pkgs/by-name/ha/halloy/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 0f32abbfc870..409ef994a296 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -101,7 +101,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mkdir -p "$APP_DIR/MacOS"
     cp -r ${finalAttrs.src}/assets/macos/Halloy.app/Contents/* "$APP_DIR"
 
-    substituteInPlace "$APP_DIR/Info.plist" \
+    substitute \
+      "${finalAttrs.src}/assets/macos/Info.plist.in" \
+      "$APP_DIR/Info.plist" \
       --replace-fail "{{ VERSION }}" "${finalAttrs.version}" \
       --replace-fail "{{ BUILD }}" "${finalAttrs.version}-nixpkgs"
 
