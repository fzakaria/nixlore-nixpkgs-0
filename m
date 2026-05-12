From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dotnet: don't evaluate missing packages
Date: Tue, 12 May 2026 12:26:03 +0000
Message-ID: <519403.patch.9a4c87c65e08@nixpkgs.nixlore.dev>
In-Reply-To: <519403@nixpkgs.nixlore.dev>
References: <519403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519403/commits/9a4c87c65e08082729671e096e75a70535c827e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the update scripts to work when the generated files have
been removed.

(cherry picked from commit 5a2c4a386e482fe0a217d4a29aec9fcc21b60cac)
---
 pkgs/development/compilers/dotnet/default.nix | 2 --
 pkgs/development/compilers/dotnet/dotnet.nix  | 9 +++++++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index b0629746d176..3eadb90bfa24 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -84,12 +84,10 @@ makeScopeWithSplicing' {
       let
         dotnet_6 = callWithUtils ./dotnet.nix {
           channel = "6.0";
-          withVMR = false;
         };
 
         dotnet_7 = callWithUtils ./dotnet.nix {
           channel = "7.0";
-          withVMR = false;
         };
 
         dotnet_8 = callWithUtils ./dotnet.nix {
diff --git a/pkgs/development/compilers/dotnet/dotnet.nix b/pkgs/development/compilers/dotnet/dotnet.nix
index b484ef3e3ef4..fd9783f9d980 100644
--- a/pkgs/development/compilers/dotnet/dotnet.nix
+++ b/pkgs/development/compilers/dotnet/dotnet.nix
@@ -5,12 +5,17 @@
   channel,
   dir ? ./. + ("/" + channel),
   buildDotnetSdk,
-  withVMR ? true,
   ...
 }@attrs:
 
 let
-  binary = buildDotnetSdk (dir + "/releases.nix");
+  binary =
+    let
+      path = dir + "/releases.nix";
+    in
+    if lib.pathExists path then buildDotnetSdk path else { };
+
+  withVMR = lib.pathExists (dir + "/release.json");
 
   sourcePackages = lib.optionalAttrs withVMR (callPackage ./source (attrs // { inherit binary; }));
 
