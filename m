From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chickenPackages_6.chicken: 6.0.0 -> 6.1.0
Date: Fri, 13 Nov 2026 16:43:15 +0000
Message-ID: <587760.patch.2e3805d6a73e@nixpkgs.nixlore.dev>
In-Reply-To: <587760@nixpkgs.nixlore.dev>
References: <587760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587760/commits/2e3805d6a73ea914f21e16d0c7c479ae081fe5e9
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also ensures the ensure-target-marker patch is only applied on
older chicken releases, since this is included in the 6.1.0 release.
---
 .../compilers/chicken/6/default.nix           |  4 ++--
 .../compilers/chicken/common/chicken.nix      | 22 +++++++++++++------
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/chicken/6/default.nix b/pkgs/development/compilers/chicken/6/default.nix
index 322d80e97141..58cd5873fe4c 100644
--- a/pkgs/development/compilers/chicken/6/default.nix
+++ b/pkgs/development/compilers/chicken/6/default.nix
@@ -1,8 +1,8 @@
 { callPackage }:
 
 callPackage ../common {
-  version = "6.0.0";
-  hash = "sha256-koNVUrG2h60mc35Cm1q6NlEL9Cn4gW7A9tM2yMtB9EM=";
+  version = "6.1.0";
+  hash = "sha256-xq7ppTdBAroxjgz65i3tXhglNGV3E3lS1/sVswlNSdg=";
   binaryVersion = 12;
   attrPath = "chickenPackages_6";
 
diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
index a86960c0cea6..9b043ef00a38 100644
--- a/pkgs/development/compilers/chicken/common/chicken.nix
+++ b/pkgs/development/compilers/chicken/common/chicken.nix
@@ -117,13 +117,16 @@ stdenv.mkDerivation (finalAttrs: {
   # - Dependencies are looked for among those the setup hook finds, not only
   #   in the repository of the target's runtime.
   # The programs using these files are compiled anew below.
-  ${if isCrossChicken then "patches" else null} = [
-    # Objects built for the target get their .target suffix before the
-    # extension, so csc still takes them for objects, and are passed to ar
-    # with it. Upstream 53b5a8d84c414c9b61c47e3877e5d465bcf8c285.
-    ./ensure-target-marker.patch
-    ./cross-chicken-install-${lib.versions.major version}.patch
-  ];
+  ${if isCrossChicken then "patches" else null} =
+    lib.optionals (lib.versionOlder finalAttrs.version "6.1.0") [
+      # Objects built for the target get their .target suffix before the
+      # extension, so csc still takes them for objects, and are passed to ar
+      # with it. Upstream 53b5a8d84c414c9b61c47e3877e5d465bcf8c285.
+      ./ensure-target-marker.patch
+    ]
+    ++ [
+      ./cross-chicken-install-${lib.versions.major version}.patch
+    ];
 
   # The target's libraries and data are assumed to be under TARGET_PREFIX, but
   # are in the lib output of the target's runtime, apart from its headers.
@@ -266,6 +269,11 @@ stdenv.mkDerivation (finalAttrs: {
       ${targetChicken}/include/chicken/chicken-config.h)")
   '';
 
+  # chicken-install -update-db needs a writable location
+  preInstall = ''
+    export CHICKEN_EGG_CACHE="$TMPDIR/chicken-egg-cache"
+  '';
+
   # Darwin has no sonames: a library linked by absolute path is loaded again if
   # another library with the same name is already loaded from elsewhere. A
   # cross chicken loads eggs built for the build platform, which link to the
