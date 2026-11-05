From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] knossosnet: modernize
Date: Thu, 05 Nov 2026 04:00:05 +0000
Message-ID: <583452.patch.3b6ccdc69037@nixpkgs.nixlore.dev>
In-Reply-To: <583452@nixpkgs.nixlore.dev>
References: <583452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583452/commits/3b6ccdc690373a6b99e0edb55ccb96493864d644
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index 075b2e64bb89..f4fcfab8a874 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -9,14 +9,17 @@
   nix-update-script,
 }:
 
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: {
   pname = "knossosnet";
   version = "1.3.13";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "KnossosNET";
     repo = "Knossos.NET";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lx7PjqbEnF2xFrUtWJ6g2qSQ++k/hyjGLQ5bl7RqWM0=";
   };
 
@@ -42,6 +45,7 @@ buildDotnetModule rec {
       desktopName = "Knossos.NET";
       comment = "Multi-platform launcher for Freespace 2 Open";
       categories = [ "Game" ];
+      startupWMClass = "Knossos.NET";
     })
   ];
 
@@ -52,7 +56,7 @@ buildDotnetModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/KnossosNET/Knossos.NET/releases/tag/v${version}";
+    changelog = "https://github.com/KnossosNET/Knossos.NET/releases/tag/${finalAttrs.src.tag}";
     description = "Multi-platform launcher for Freespace 2 Open";
     homepage = "https://fsnebula.org/knossos/";
     license = lib.licenses.gpl3Only;
@@ -60,4 +64,4 @@ buildDotnetModule rec {
     maintainers = with lib.maintainers; [ cdombroski ];
     platforms = lib.platforms.unix;
   };
-}
+})
