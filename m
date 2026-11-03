From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: forward URLs from desktop entries
Date: Tue, 03 Nov 2026 22:00:16 +0000
Message-ID: <582842.patch.3dd90d045ac1@nixpkgs.nixlore.dev>
In-Reply-To: <582842@nixpkgs.nixlore.dev>
References: <582842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582842/commits/3dd90d045ac107304767596bf8e06b2b0b63fd15
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `--url -- %u` so desktop launchers forward `discord://` URLs to Discord
---
 pkgs/by-name/di/discord/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index d553dbf275fb..a205420770b2 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -285,7 +285,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   desktopItem = makeDesktopItem {
     name = pname;
-    exec = binaryName;
+    exec = "${binaryName} --url -- %u";
     icon = pname;
     inherit desktopName;
     comment = meta.description;
