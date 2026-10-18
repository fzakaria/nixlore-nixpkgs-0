From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodtool: fix update script
Date: Sun, 18 Oct 2026 14:48:01 +0000
Message-ID: <575629.patch.f24c831fa635@nixpkgs.nixlore.dev>
In-Reply-To: <575629@nixpkgs.nixlore.dev>
References: <575629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575629/commits/f24c831fa635bf11a3abbb62b97b4c9e51fdfb63
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodtool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nodtool/package.nix b/pkgs/by-name/no/nodtool/package.nix
index 7dfea5d441e9..cc7409283493 100644
--- a/pkgs/by-name/no/nodtool/package.nix
+++ b/pkgs/by-name/no/nodtool/package.nix
@@ -78,7 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
   };
 
   meta = {
