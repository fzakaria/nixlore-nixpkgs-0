From: "Commander" <commander@te.rrori.st>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgba: add `libsForQt5.qt5.qtwayland` as a buildInput
Date: Sun, 10 Aug 2025 16:17:53 +0000
Message-ID: <432560.patch.f8cc6dae675b@nixpkgs.nixlore.dev>
In-Reply-To: <432560@nixpkgs.nixlore.dev>
References: <432560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432560/commits/f8cc6dae675bbeeee23434bb1ef870eefefd198c
X-GitHub-Login: Commander07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a crash when the qt frontend is opened.
---
 pkgs/by-name/mg/mgba/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
index 5d42106e7fe9..3c8c2823445f 100644
--- a/pkgs/by-name/mg/mgba/package.nix
+++ b/pkgs/by-name/mg/mgba/package.nix
@@ -24,6 +24,7 @@ let
     qtmultimedia
     qttools
     wrapQtAppsHook
+    qtwayland
     ;
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -66,7 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     qtmultimedia
     qttools
   ]
-  ++ lib.optionals enableDiscordRpc [ discord-rpc ];
+  ++ lib.optionals enableDiscordRpc [ discord-rpc ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
 
   cmakeFlags = [
     (lib.cmakeBool "USE_DISCORD_RPC" enableDiscordRpc)
