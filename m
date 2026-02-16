From: "hideyosh1" <penelope.zhong@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] wine: Add stable_11 (wine 11.0)
Date: Mon, 16 Feb 2026 12:12:25 +0000
Message-ID: <491013.patch.d6ffbece4b2c@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/d6ffbece4b2cec1a5ed0dbceecea8fe8bd81886e
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add wine 11.0 as a new stable_11 release, keeping stable at 10.0.

(cherry picked from commit b84ad96a148503499c27c1a0613dfd9fdc5d37fb)
---
 pkgs/applications/emulators/wine/default.nix |  4 ++++
 pkgs/applications/emulators/wine/sources.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 pkgs/top-level/wine-packages.nix             |  3 +++
 4 files changed, 29 insertions(+)

diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index 7fc216ef342d..c9dd5b67ae82 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -56,6 +56,10 @@ let
       src = sources.stable;
       useStaging = false;
     };
+    stable_11 = {
+      src = sources.stable_11;
+      useStaging = false;
+    };
     unstable = {
       src = sources.unstable;
       useStaging = false;
diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index b4450115b026..9e31f7132489 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -131,6 +131,26 @@ rec {
     '';
   };
 
+  stable_11 = fetchurl rec {
+    version = "11.0";
+    url = "https://dl.winehq.org/wine/source/11.0/wine-${version}.tar.xz";
+    hash = "sha256-wHpoV5M8H8YN/1RI1585ySSBwenbWqYo250DWERuBwE=";
+
+    inherit (stable) gecko32 gecko64;
+
+    ## see http://wiki.winehq.org/Mono
+    mono = fetchurl rec {
+      version = "10.0.0";
+      url = "https://dl.winehq.org/wine/wine-mono/${version}/wine-mono-${version}-x86.msi";
+      hash = "sha256-26ynPl0J96OnwVetBCia+cpHw87XAS1GVEpgcEaQK4c=";
+    };
+
+    patches = [
+      # Also look for root certificates at $NIX_SSL_CERT_FILE
+      ./cert-path.patch
+    ];
+  };
+
   unstable = fetchurl rec {
     # NOTE: Don't forget to change the hash for staging as well.
     version = "10.20";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91008b59c94e..462758cea33e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14266,6 +14266,8 @@ with pkgs;
           waylandFull
           yabridge
           fonts
+          stable_11
+          stableFull_11
           ;
       }
     );
diff --git a/pkgs/top-level/wine-packages.nix b/pkgs/top-level/wine-packages.nix
index 627b190bf5d9..e8dfd56ac989 100644
--- a/pkgs/top-level/wine-packages.nix
+++ b/pkgs/top-level/wine-packages.nix
@@ -71,4 +71,7 @@ rec {
       yabridge = base.override { wineRelease = "yabridge"; };
     in
     if wineBuild == "wineWow" then yabridge else lib.dontDistribute yabridge;
+
+  stable_11 = base.override { wineRelease = "stable_11"; };
+  stableFull_11 = full.override { wineRelease = "stable_11"; };
 }
