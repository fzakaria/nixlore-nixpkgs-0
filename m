From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steam.buildRuntimeEnv: plumb privateTmp
Date: Fri, 08 Aug 2025 20:56:18 +0000
Message-ID: <432098.patch.cb55cd0848f1@nixpkgs.nixlore.dev>
In-Reply-To: <432098@nixpkgs.nixlore.dev>
References: <432098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432098/commits/cb55cd0848f11424ef6042551efa482fe5038873
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heroic/package.nix | 4 +++-
 pkgs/by-name/st/steam/package.nix  | 3 +++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index d68acae65911..4884a733ecd1 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -5,7 +5,7 @@
   extraLibraries ? pkgs: [ ],
 }:
 
-(steam.override { privateTmp = false; }).buildRuntimeEnv {
+steam.buildRuntimeEnv {
   pname = "heroic";
   inherit (heroic-unwrapped) version meta;
 
@@ -19,4 +19,6 @@
     ln -s ${heroic-unwrapped}/share/applications $out/share
     ln -s ${heroic-unwrapped}/share/icons $out/share
   '';
+
+  privateTmp = false;
 }
diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 06c08f7490ef..99b28d32bb68 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -21,6 +21,7 @@ let
       extraPreBwrapCmds ? "",
       extraBwrapArgs ? [ ],
       extraEnv ? { },
+      privateTmp ? true,
       ...
     }@args:
     buildFHSEnv (
@@ -150,6 +151,7 @@ buildRuntimeEnv {
     extraPreBwrapCmds
     extraBwrapArgs
     extraEnv
+    privateTmp
     ;
 
   runScript = writeShellScript "steam-wrapped" ''
@@ -175,6 +177,7 @@ buildRuntimeEnv {
             extraPreBwrapCmds
             extraBwrapArgs
             extraEnv
+            privateTmp
             ;
 
           runScript = writeShellScript "steam-run" ''
