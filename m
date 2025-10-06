From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] parallel-launcher: disable discord-rpc
Date: Mon, 06 Oct 2025 18:04:44 +0000
Message-ID: <449212.patch.297f8fb901ff@nixpkgs.nixlore.dev>
In-Reply-To: <449212@nixpkgs.nixlore.dev>
References: <449212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449212/commits/297f8fb901ffc15d1a1f425b4875c50247dcc5c5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/pa/parallel-launcher/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-launcher/package.nix b/pkgs/by-name/pa/parallel-launcher/package.nix
index babe4a9c08d5..9da8b75c3b34 100644
--- a/pkgs/by-name/pa/parallel-launcher/package.nix
+++ b/pkgs/by-name/pa/parallel-launcher/package.nix
@@ -20,6 +20,7 @@
   # Allow overrides for the RetroArch core and declarative settings
   parallel-n64-core ? parallel-launcher.passthru.parallel-n64-core,
   extraRetroArchSettings ? { },
+  withDiscordRpc ? false,
 }:
 let
   # Converts a version string like x.y.z to vx.y-z
@@ -88,12 +89,12 @@ stdenv.mkDerivation (
 
     buildInputs = [
       SDL2
-      discord-rpc
       libgcrypt
       sqlite
       qt5.qtbase
       qt5.qtsvg
-    ];
+    ]
+    ++ lib.optional withDiscordRpc discord-rpc;
 
     qtWrapperArgs = [
       "--prefix PATH : ${
