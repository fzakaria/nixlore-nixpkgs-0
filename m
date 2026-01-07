From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woof-doom: fix update script and license
Date: Wed, 07 Jan 2026 22:40:22 +0000
Message-ID: <477895.patch.13fb51023595@nixpkgs.nixlore.dev>
In-Reply-To: <477895@nixpkgs.nixlore.dev>
References: <477895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477895/commits/13fb5102359560afd779a6ffa24ff28530146824
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woof-doom/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/woof-doom/package.nix b/pkgs/by-name/wo/woof-doom/package.nix
index 1865edf505af..499f131ad9fe 100644
--- a/pkgs/by-name/wo/woof-doom/package.nix
+++ b/pkgs/by-name/wo/woof-doom/package.nix
@@ -55,13 +55,18 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_DISCORD_RPC" withDiscordRpc)
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "woof_(.*)"
+    ];
+  };
 
   meta = {
     description = "Doom source port based on Boom/MBF";
     homepage = "https://github.com/fabiangreffrath/woof";
     changelog = "https://github.com/fabiangreffrath/woof/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ keenanweaver ];
     mainProgram = "woof";
     platforms = lib.platforms.unix;
