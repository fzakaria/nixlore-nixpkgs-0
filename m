From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pantheon.wingpanel: 8.0.3 -> 8.0.4
Date: Wed, 03 Dec 2025 15:29:04 +0000
Message-ID: <467512.patch.a37b8e984fe5@nixpkgs.nixlore.dev>
In-Reply-To: <467512@nixpkgs.nixlore.dev>
References: <467512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467512/commits/a37b8e984fe5be513afa378cd3a956dc397ea121
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/wingpanel/compare/8.0.3...8.0.4
---
 .../pantheon/desktop/wingpanel/default.nix         | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
index 51e5620f3f8d..bfef347d2be9 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   nix-update-script,
   wayland-scanner,
   wrapGAppsHook3,
@@ -25,24 +24,17 @@
 
 stdenv.mkDerivation rec {
   pname = "wingpanel";
-  version = "8.0.3";
+  version = "8.0.4";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "wingpanel";
-    rev = version;
-    sha256 = "sha256-3UNtqfDqgclRE8Pe9N8rOt6i2FG6lKNfJAv5Q2OYXUU=";
+    tag = version;
+    hash = "sha256-+m1TydQtbXuA7uS6hZVC8z6JgOUxDh/QXL/4tROHhwk=";
   };
 
   patches = [
     ./indicators.patch
-
-    # Fix build with gala 8.3.0
-    # https://github.com/elementary/wingpanel/pull/642
-    (fetchpatch {
-      url = "https://github.com/elementary/wingpanel/commit/4476df2573797310e254695a66c099b32afe9736.patch";
-      hash = "sha256-99zzXbaeW/ijqPXN7tQexMPWsUW4pX7e0tcxASBVbvI=";
-    })
   ];
 
   depsBuildBuild = [
