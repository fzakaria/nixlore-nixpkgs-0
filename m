From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] hdr10plus_tool: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:28 +0000
Message-ID: <498095.patch.e78f4e854690@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/e78f4e85469001fd05450382455bd8e59642dae1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdr10plus_tool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus_tool/package.nix b/pkgs/by-name/hd/hdr10plus_tool/package.nix
index 912776b6c5dc..8658b1c63fb9 100644
--- a/pkgs/by-name/hd/hdr10plus_tool/package.nix
+++ b/pkgs/by-name/hd/hdr10plus_tool/package.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   passthru.updateScript = lib.getExe (writeShellApplication {
-    name = "update-${finalAttrs.pname}";
+    name = "update-hdr10plus_tool";
     runtimeInputs = [
       nixVersions.latest
       nix-update
@@ -43,8 +43,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
 
     text = ''
-      nix-update ${finalAttrs.pname}
-      src="$(nix eval -f . --raw ${finalAttrs.pname}.src)"
+      nix-update hdr10plus_tool
+      src="$(nix eval -f . --raw hdr10plus_tool.src)"
       libver="$(tq -f "$src/hdr10plus/Cargo.toml" package.version)"
       nix-update ${hdr10plus.pname} --version "$libver"
     '';
