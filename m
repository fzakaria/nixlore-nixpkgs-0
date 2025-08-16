From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lact: 0.8.0 -> 0.8.1
Date: Sat, 16 Aug 2025 07:02:54 +0000
Message-ID: <434159.patch.42660310777f@nixpkgs.nixlore.dev>
In-Reply-To: <434159@nixpkgs.nixlore.dev>
References: <434159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434159/commits/42660310777fe3ff1a34c3d2413da5b77f20bbbe
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove merged patches
Updated postPatch according to the changelog:
https://github.com/ilya-zlobintsev/LACT/compare/v0.8.0...v0.8.1
---
 pkgs/by-name/la/lact/package.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 15285c29188f..b72bf30fdbf1 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   wrapGAppsHook4,
+  bashNonInteractive,
   gdk-pixbuf,
   gtk4,
   libdrm,
@@ -18,21 +19,20 @@
   hwdata,
   fuse3,
   autoAddDriverRunpath,
-  fetchpatch,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lact";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "ilya-zlobintsev";
     repo = "LACT";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HsDVz9Wd1WoGWIB4Cs/GsvC7RDyHAeXfFGXZDWEmo/c=";
+    hash = "sha256-bgMQTiNeJR6zPTy/YpQ0oI1oGBzCf+VtBUn6pgADZAY=";
   };
 
-  cargoHash = "sha256-fgF7gOXxB9sQqA5H1hw6A0Fb5tTBPySAbSxVhcKVhcM=";
+  cargoHash = "sha256-VxyYnX6AW+AS4NOB1XZXi2Dyrf4rtJzKHXMYwgLY6pQ=";
 
   nativeBuildInputs = [
     pkg-config
@@ -68,14 +68,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ]
   );
 
-  patches = [
-    (fetchpatch {
-      name = "fix-tests::snapshot_everything-due-to-outdated-hwdata-649.patch";
-      url = "https://github.com/ilya-zlobintsev/LACT/commit/c9a59e48a36d590d7522c22bd15a8f9208bef0ee.patch";
-      hash = "sha256-Ehq8vRosqyqpRPeabkdpBHBF6ONqSJHOeq3AXw8PXPU=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace lact-daemon/src/system.rs \
       --replace-fail 'Command::new("uname")' 'Command::new("${coreutils}/bin/uname")'
@@ -83,9 +75,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace lact-daemon/src/server/handler.rs \
       --replace-fail 'run_command("journalctl",'  'run_command("${systemdMinimal}/bin/journalctl",'
 
+    substituteInPlace lact-daemon/src/server/handler.rs \
+      --replace-fail 'Command::new("sh")' 'Command::new("${bashNonInteractive}/bin/bash")'
+
     substituteInPlace lact-daemon/src/server/vulkan.rs \
       --replace-fail 'Command::new("vulkaninfo")' 'Command::new("${vulkan-tools}/bin/vulkaninfo")'
 
+    substituteInPlace lact-daemon/src/socket.rs \
+      --replace-fail 'run_command("chown"' 'run_command("${coreutils}/bin/chown"'
+
     substituteInPlace res/lactd.service \
       --replace-fail ExecStart={lact,$out/bin/lact}
 
