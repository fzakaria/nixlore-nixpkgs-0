From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] steampackages: fix aliases & convert to throw
Date: Tue, 09 Sep 2025 15:45:01 +0000
Message-ID: <441492.patch.4b15f1b7fc7d@nixpkgs.nixlore.dev>
In-Reply-To: <441492@nixpkgs.nixlore.dev>
References: <441492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441492/commits/4b15f1b7fc7daf15c86c013969650e08124ba74d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The move to alias/drop files split up the `steamPackages` attrset, which
would shadow some of the aliases. This fixes it by turning the warnings
into throws (it's time!) and then keeping the respective throws twice,
so that they work right now - and keep working when 26.06 is dropped.
---
 pkgs/top-level/aliases.nix               | 6 ------
 pkgs/top-level/aliases/drop-in-26.05.nix | 6 +++++-
 pkgs/top-level/aliases/drop-in-27.05.nix | 6 ++++++
 3 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a4d5717fb454..c18a50ec642d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1096,12 +1096,6 @@ in
   spotify-unwrapped = spotify; # added 2022-11-06
   ssm-agent = amazon-ssm-agent; # Added 2023-10-17
   starpls-bin = starpls;
-  steamPackages = {
-    steam = lib.warnOnInstantiate "`steamPackages.steam` has been moved to top level as `steam-unwrapped`" steam-unwrapped;
-    steam-fhsenv = lib.warnOnInstantiate "`steamPackages.steam-fhsenv` has been moved to top level as `steam`" steam;
-    steam-fhsenv-small = lib.warnOnInstantiate "`steamPackages.steam-fhsenv-small` has been moved to top level as `steam`. There is no longer a -small variant" steam;
-    steamcmd = lib.warnOnInstantiate "`steamPackages.steamcmd` has been moved to top level as `steamcmd`" steamcmd;
-  };
   steam-small = steam; # Added 2024-09-12
   steam-run-native = steam-run; # added 2022-02-21
   StormLib = stormlib; # Added 2024-01-21
diff --git a/pkgs/top-level/aliases/drop-in-26.05.nix b/pkgs/top-level/aliases/drop-in-26.05.nix
index 89d866dcaa56..579bdb0f7717 100644
--- a/pkgs/top-level/aliases/drop-in-26.05.nix
+++ b/pkgs/top-level/aliases/drop-in-26.05.nix
@@ -415,9 +415,13 @@
   srvc = throw "'srvc' has been removed, as it was broken and unmaintained"; # Added 2024-09-09
   starspace = throw "starspace has been removed from nixpkgs, as it was broken"; # Added 2024-07-15
   steamPackages = {
-    steamArch = throw "`steamPackages.steamArch` has been removed as it's no longer applicable"; # Added 2024-10-23
+    steam = throw "`steamPackages.steam` has been moved to top level as `steam-unwrapped`";
+    steam-fhsenv = throw "`steamPackages.steam-fhsenv` has been moved to top level as `steam`";
+    steam-fhsenv-small = throw "`steamPackages.steam-fhsenv-small` has been moved to top level as `steam`. There is no longer a -small variant";
     steam-runtime = throw "`steamPackages.steam-runtime` has been removed, as it's no longer supported or necessary"; # Added 2024-10-23
     steam-runtime-wrapped = throw "`steamPackages.steam-runtime-wrapped` has been removed, as it's no longer supported or necessary"; # Added 2024-10-23
+    steamArch = throw "`steamPackages.steamArch` has been removed as it's no longer applicable"; # Added 2024-10-23
+    steamcmd = throw "`steamPackages.steamcmd` has been moved to top level as `steamcmd`";
   };
   sumokoin = throw "sumokoin has been removed as it was abandoned upstream"; # Added 2024-11-23
   swig1 = throw "swig1 has been removed as it is obsolete"; # Added 2024-08-23
diff --git a/pkgs/top-level/aliases/drop-in-27.05.nix b/pkgs/top-level/aliases/drop-in-27.05.nix
index 8754652faa47..7b47245289d5 100644
--- a/pkgs/top-level/aliases/drop-in-27.05.nix
+++ b/pkgs/top-level/aliases/drop-in-27.05.nix
@@ -242,6 +242,12 @@
   sonusmix = throw "'sonusmix' has been removed due to lack of maintenance"; # Added 2025-08-27
   sourcehut = throw "'sourcehut.*' has been removed due to being broken and unmaintained"; # Added 2025-06-15
   station = throw "station has been removed from nixpkgs, as there were no committers among its maintainers to unblock security issues"; # added 2025-06-16
+  steamPackages = {
+    steam = throw "`steamPackages.steam` has been moved to top level as `steam-unwrapped`";
+    steam-fhsenv = throw "`steamPackages.steam-fhsenv` has been moved to top level as `steam`";
+    steam-fhsenv-small = throw "`steamPackages.steam-fhsenv-small` has been moved to top level as `steam`. There is no longer a -small variant";
+    steamcmd = throw "`steamPackages.steamcmd` has been moved to top level as `steamcmd`";
+  };
   strawberry-qt5 = throw "strawberry-qt5 has been replaced by strawberry"; # Added 2024-11-22 and updated 2025-07-19
   strawberry-qt6 = throw "strawberry-qt6 has been replaced by strawberry"; # Added 2025-07-19
   sumaclust = throw "'sumaclust' has been removed as it was archived upstream and broken with GCC 14"; # Added 2025-06-14
