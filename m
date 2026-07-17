From: "iljasrb" <173992839+iljasrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] scenefx: 0.4.1 -> 0.5
Date: Fri, 17 Jul 2026 13:20:31 +0000
Message-ID: <542944.patch.51b4b1e653bd@nixpkgs.nixlore.dev>
In-Reply-To: <542944@nixpkgs.nixlore.dev>
References: <542944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542944/commits/51b4b1e653bdbecbc36ef9e6e7bc28981f97db87
X-GitHub-Login: iljasrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenefx/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
index 0b0466ea1f43..e40333e90913 100644
--- a/pkgs/by-name/sc/scenefx/package.nix
+++ b/pkgs/by-name/sc/scenefx/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   meson,
   ninja,
-  wlroots_0_19,
+  wlroots_0_20,
   scdoc,
   pkg-config,
   wayland,
@@ -13,6 +13,7 @@
   pixman,
   wayland-protocols,
   libGL,
+  lcms2,
   libgbm,
   libxcb,
   libxcb-wm,
@@ -23,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scenefx";
-  version = "0.4.1";
+  version = "0.5";
 
   src = fetchFromGitHub {
     owner = "wlrfx";
     repo = "scenefx";
     tag = finalAttrs.version;
-    hash = "sha256-XD5EcquaHBg5spsN06fPHAjVCb1vOMM7oxmjZZ/PxIE=";
+    hash = "sha256-vUjLG6eubEhJJVa9LPygIcVmNoHwYbSUTJcWEcbxnU4=";
   };
 
   strictDeps = true;
@@ -51,11 +52,12 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libgbm
     libxcb
+    lcms2
     libxcb-wm
     pixman
     wayland
     wayland-protocols
-    wlroots_0_19
+    wlroots_0_20
   ];
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
