From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: fix problems with --runtime flags
Date: Sun, 10 Aug 2025 21:25:13 +0000
Message-ID: <432571.c3172903526@nixpkgs.nixlore.dev>
In-Reply-To: <432571@nixpkgs.nixlore.dev>
References: <432571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432571#issuecomment-3172903526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would solve the duplication like:

```diff
diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
index 385747878758..432c5530b7fb 100644
--- a/pkgs/applications/misc/ArchiSteamFarm/default.nix
+++ b/pkgs/applications/misc/ArchiSteamFarm/default.nix
@@ -9,6 +9,14 @@
   callPackage,
 }:
 
+let
+  plugins = [
+    "ArchiSteamFarm.OfficialPlugins.ItemsMatcher"
+    "ArchiSteamFarm.OfficialPlugins.MobileAuthenticator"
+    "ArchiSteamFarm.OfficialPlugins.Monitoring"
+    "ArchiSteamFarm.OfficialPlugins.SteamTokenDumper"
+  ];
+in
 buildDotnetModule rec {
   pname = "ArchiSteamFarm";
   # nixpkgs-update: no auto update
@@ -26,13 +34,9 @@
 
   nugetDeps = ./deps.json;
 
-  projectFile = [
+  projectFiles = [
     "ArchiSteamFarm"
-    "ArchiSteamFarm.OfficialPlugins.ItemsMatcher"
-    "ArchiSteamFarm.OfficialPlugins.MobileAuthenticator"
-    "ArchiSteamFarm.OfficialPlugins.Monitoring"
-    "ArchiSteamFarm.OfficialPlugins.SteamTokenDumper"
-  ];
+  ] ++ plugins;
   testProjectFile = "ArchiSteamFarm.Tests";
 
   executable = "ArchiSteamFarm";
@@ -76,10 +80,7 @@
       dotnetInstallPhase
     }
 
-    buildPlugin ArchiSteamFarm.OfficialPlugins.ItemsMatcher
-    buildPlugin ArchiSteamFarm.OfficialPlugins.MobileAuthenticator
-    buildPlugin ArchiSteamFarm.OfficialPlugins.Monitoring
-    buildPlugin ArchiSteamFarm.OfficialPlugins.SteamTokenDumper
+  '' + lib.concatStringsSep (p: "buildPlugin ${p}\n") plugins + ''
 
     chmod +x $out/lib/ArchiSteamFarm/ArchiSteamFarm.dll
     wrapDotnetProgram $out/lib/ArchiSteamFarm/ArchiSteamFarm.dll $out/bin/ArchiSteamFarm

```
