From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] discord: refactor to use callPackage
Date: Sun, 28 Sep 2025 20:00:30 +0000
Message-ID: <446990.patch.17c9c6bbd7d8@nixpkgs.nixlore.dev>
In-Reply-To: <446990@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990/commits/17c9c6bbd7d8ce0f4b48579517367958f67afa23
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../instant-messengers/discord/default.nix    | 194 ++++++++++--------
 pkgs/top-level/all-packages.nix               |  30 +--
 2 files changed, 116 insertions(+), 108 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index ee1c5084c27d..e911bde0a25b 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -1,69 +1,115 @@
 {
-  branch ? "stable",
   callPackage,
   fetchurl,
   lib,
   stdenv,
 }:
 let
-  versions =
-    if stdenv.hostPlatform.isLinux then
-      {
-        stable = "0.0.111";
-        ptb = "0.0.161";
-        canary = "0.0.761";
-        development = "0.0.89";
-      }
-    else
-      {
-        stable = "0.0.362";
-        ptb = "0.0.192";
-        canary = "0.0.867";
-        development = "0.0.100";
-      };
-  version = versions.${branch};
-  srcs = rec {
+  variants = rec {
     x86_64-linux = {
-      stable = fetchurl {
-        url = "https://stable.dl2.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
-        hash = "sha256-o4U6i223Agtbt1N9v0GO/Ivx68OQcX/N3mHXUX2gruA=";
+      discord = rec {
+        version = "0.0.111";
+
+        src = fetchurl {
+          url = "https://stable.dl2.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
+          hash = "sha256-o4U6i223Agtbt1N9v0GO/Ivx68OQcX/N3mHXUX2gruA=";
+        };
+
+        branch = "stable";
+        binaryName = desktopName;
+        desktopName = "Discord";
       };
-      ptb = fetchurl {
-        url = "https://ptb.dl2.discordapp.net/apps/linux/${version}/discord-ptb-${version}.tar.gz";
-        hash = "sha256-pDWOnj8tQK9runi/QzcvEFbNGCwAb/gISM9LrLoTzxM=";
+      discord-ptb = rec {
+        version = "0.0.161";
+
+        src = fetchurl {
+          url = "https://ptb.dl2.discordapp.net/apps/linux/${version}/discord-ptb-${version}.tar.gz";
+          hash = "sha256-pDWOnj8tQK9runi/QzcvEFbNGCwAb/gISM9LrLoTzxM=";
+        };
+
+        branch = "ptb";
+        binaryName = "DiscordPTB";
+        desktopName = "Discord PTB";
       };
-      canary = fetchurl {
-        url = "https://canary.dl2.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
-        hash = "sha256-L3MIcrz/xj8zOb2QVXBrBCHGt4BdHhjwKpPZ4iClQYQ=";
+      discord-canary = rec {
+        version = "0.0.761";
+
+        src = fetchurl {
+          url = "https://canary.dl2.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
+          hash = "sha256-L3MIcrz/xj8zOb2QVXBrBCHGt4BdHhjwKpPZ4iClQYQ=";
+        };
+
+        branch = "canary";
+        binaryName = "DiscordCanary";
+        desktopName = "Discord Canary";
       };
-      development = fetchurl {
-        url = "https://development.dl2.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
-        hash = "sha256-ZMsBR0LAISrM3dib8fehW/eZGkwSCinQF60jJG76O7M=";
+      discord-development = rec {
+        version = "0.0.89";
+
+        src = fetchurl {
+          url = "https://development.dl2.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
+          hash = "sha256-ZMsBR0LAISrM3dib8fehW/eZGkwSCinQF60jJG76O7M=";
+        };
+
+        branch = "development";
+        binaryName = "DiscordDevelopment";
+        desktopName = "Discord Development";
       };
     };
     x86_64-darwin = {
-      stable = fetchurl {
-        url = "https://stable.dl2.discordapp.net/apps/osx/${version}/Discord.dmg";
-        hash = "sha256-DHe0WwJOB3mm1HbQwEOJ9NWqxzhOBQynhjJXYSNvA/k=";
+      discord = rec {
+        version = "0.0.362";
+
+        src = fetchurl {
+          url = "https://stable.dl2.discordapp.net/apps/osx/${version}/Discord.dmg";
+          hash = "sha256-DHe0WwJOB3mm1HbQwEOJ9NWqxzhOBQynhjJXYSNvA/k=";
+        };
+
+        branch = "stable";
+        binaryName = desktopName;
+        desktopName = "Discord";
       };
-      ptb = fetchurl {
-        url = "https://ptb.dl2.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
-        hash = "sha256-AZ9enKJf6WZLELFLKrzeyAR/Q/pzD8SGvCPcInS8vsk=";
+      discord-ptb = rec {
+        version = "0.0.192";
+
+        src = fetchurl {
+          url = "https://ptb.dl2.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
+          hash = "sha256-AZ9enKJf6WZLELFLKrzeyAR/Q/pzD8SGvCPcInS8vsk=";
+        };
+
+        branch = "ptb";
+        binaryName = desktopName;
+        desktopName = "Discord PTB";
       };
-      canary = fetchurl {
-        url = "https://canary.dl2.discordapp.net/apps/osx/${version}/DiscordCanary.dmg";
-        hash = "sha256-67B2wZRZEOKutMPsrRlc96UZWShYLAgwOoF2/QzBgzE=";
+      discord-canary = rec {
+        version = "0.0.867";
+
+        src = fetchurl {
+          url = "https://canary.dl2.discordapp.net/apps/osx/${version}/DiscordCanary.dmg";
+          hash = "sha256-67B2wZRZEOKutMPsrRlc96UZWShYLAgwOoF2/QzBgzE=";
+        };
+
+        branch = "canary";
+        binaryName = desktopName;
+        desktopName = "Discord Canary";
       };
-      development = fetchurl {
-        url = "https://development.dl2.discordapp.net/apps/osx/${version}/DiscordDevelopment.dmg";
-        hash = "sha256-PknNHr9txxp3+nO7FgHH7n04qx6p6Jzbs92/Hcfh13Y=";
+      discord-development = rec {
+        version = "0.0.100";
+
+        src = fetchurl {
+          url = "https://development.dl2.discordapp.net/apps/osx/${version}/DiscordDevelopment.dmg";
+          hash = "sha256-PknNHr9txxp3+nO7FgHH7n04qx6p6Jzbs92/Hcfh13Y=";
+        };
+
+        branch = "development";
+        binaryName = desktopName;
+        desktopName = "Discord Development";
       };
     };
+
     aarch64-darwin = x86_64-darwin;
+    default = x86_64-linux; # Used for unsupported platforms, so we can return *something* there.
   };
-  src =
-    srcs.${stdenv.hostPlatform.system}.${branch}
-      or (throw "${stdenv.hostPlatform.system} not supported on ${branch}");
 
   meta = {
     description = "All-in-one cross-platform voice and text chat for gamers";
@@ -86,43 +132,23 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
   package = if stdenv.hostPlatform.isLinux then ./linux.nix else ./darwin.nix;
-
-  packages = (
-    builtins.mapAttrs
-      (
-        _: value:
-        callPackage package (
-          value
-          // {
-            inherit src version branch;
-            meta = meta // {
-              mainProgram = value.binaryName;
-            };
-          }
-        )
-      )
-      {
-        stable = {
-          pname = "discord";
-          binaryName = "Discord";
-          desktopName = "Discord";
-        };
-        ptb = rec {
-          pname = "discord-ptb";
-          binaryName = if stdenv.hostPlatform.isLinux then "DiscordPTB" else desktopName;
-          desktopName = "Discord PTB";
-        };
-        canary = rec {
-          pname = "discord-canary";
-          binaryName = if stdenv.hostPlatform.isLinux then "DiscordCanary" else desktopName;
-          desktopName = "Discord Canary";
-        };
-        development = rec {
-          pname = "discord-development";
-          binaryName = if stdenv.hostPlatform.isLinux then "DiscordDevelopment" else desktopName;
-          desktopName = "Discord Development";
-        };
-      }
-  );
 in
-packages.${branch}
+lib.genAttrs [ "discord" "discord-ptb" "discord-canary" "discord-development" ] (
+  pname:
+  let
+    args = (variants.${stdenv.hostPlatform.system} or variants.default).${pname};
+  in
+  callPackage package (
+    args
+    // {
+      inherit pname;
+
+      meta = meta // {
+        mainProgram = args.binaryName;
+      };
+    }
+  )
+)
+// {
+  supportedSystems = builtins.attrNames variants;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0faefd73c32d..d4490e8410d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15046,30 +15046,12 @@ with pkgs;
 
   httraqt = libsForQt5.callPackage ../tools/backup/httrack/qt.nix { };
 
-  # Overriding does not work when using callPackage on discord using import instead. (https://github.com/NixOS/nixpkgs/pull/179906)
-  discord = import ../applications/networking/instant-messengers/discord {
-    inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl;
-    branch = "stable";
-  };
-
-  discord-ptb = import ../applications/networking/instant-messengers/discord {
-    inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl;
-    branch = "ptb";
-  };
-
-  discord-canary = import ../applications/networking/instant-messengers/discord {
-    inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl;
-    branch = "canary";
-  };
-
-  discord-development = import ../applications/networking/instant-messengers/discord {
-    inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl;
-    branch = "development";
-  };
+  inherit (callPackage ../applications/networking/instant-messengers/discord { })
+    discord
+    discord-ptb
+    discord-canary
+    discord-development
+    ;
 
   discord-screenaudio =
     qt6Packages.callPackage ../applications/networking/instant-messengers/discord-screenaudio
