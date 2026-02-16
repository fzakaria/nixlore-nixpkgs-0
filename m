From: "hideyosh1" <penelope.zhong@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] wine: Add staging_11 (wine-staging 11.1)
Date: Mon, 16 Feb 2026 12:12:26 +0000
Message-ID: <491013.patch.69c325f1b809@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/69c325f1b809b2c8c5a83ebf794bef1b1cb1ac3e
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add wine-staging 11.1 as a new staging_11 release, keeping staging at 10.20.

(cherry picked from commit 4853fd1eb6dac8aab8bd684a31c09f2559a071c9)
---
 pkgs/applications/emulators/wine/default.nix |  5 ++++
 pkgs/applications/emulators/wine/sources.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 pkgs/top-level/wine-packages.nix             |  3 +++
 4 files changed, 36 insertions(+)

diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index c9dd5b67ae82..ad0db91c0685 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -71,6 +71,11 @@ let
       pnameSuffix = "-staging";
       useStaging = true;
     };
+    staging_11 = {
+      src = sources.unstable_11;
+      pnameSuffix = "-staging";
+      useStaging = true;
+    };
     # "yabridge" enables staging too --- we are not interested in
     # yabridge without the staging patches applied.
     yabridge = {
diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index 9e31f7132489..3f0c091aadbf 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -214,6 +214,32 @@ rec {
     '';
   };
 
+  unstable_11 = fetchurl rec {
+    # NOTE: Don't forget to change the hash for staging as well.
+    version = "11.1";
+    url = "https://dl.winehq.org/wine/source/11.x/wine-${version}.tar.xz";
+    hash = "sha256-v0x8j7XYwfZW8wor6pOHDIXxP/gxGrL2Hd75AOsoy48=";
+
+    patches = [
+      # Also look for root certificates at $NIX_SSL_CERT_FILE
+      ./cert-path.patch
+    ];
+
+    # see https://gitlab.winehq.org/wine/wine-staging
+    staging = fetchFromGitLab {
+      inherit version;
+      hash = "sha256-KBiESkLVEEWyUPzv1I7j8U9zjqfYdF+FL6wRCcIE290=";
+      domain = "gitlab.winehq.org";
+      owner = "wine";
+      repo = "wine-staging";
+      rev = "v${version}";
+
+      disabledPatchsets = [ ];
+    };
+
+    inherit (unstable) gecko32 gecko64 mono;
+  };
+
   yabridge = fetchurl rec {
     # NOTE: This is a pinned version with staging patches; don't forget to update them as well
     version = "9.21";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 462758cea33e..6a1fded71e5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14268,6 +14268,8 @@ with pkgs;
           fonts
           stable_11
           stableFull_11
+          staging_11
+          stagingFull_11
           ;
       }
     );
diff --git a/pkgs/top-level/wine-packages.nix b/pkgs/top-level/wine-packages.nix
index e8dfd56ac989..bccef7eba8e2 100644
--- a/pkgs/top-level/wine-packages.nix
+++ b/pkgs/top-level/wine-packages.nix
@@ -74,4 +74,7 @@ rec {
 
   stable_11 = base.override { wineRelease = "stable_11"; };
   stableFull_11 = full.override { wineRelease = "stable_11"; };
+
+  staging_11 = base.override { wineRelease = "staging_11"; };
+  stagingFull_11 = full.override { wineRelease = "staging_11"; };
 }
