From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce.xfdashboard: 1.0.0 -> 1.0.0-unstable-2025-07-18
Date: Sun, 20 Jul 2025 05:44:02 +0000
Message-ID: <426832.patch.cc944d2c5036@nixpkgs.nixlore.dev>
In-Reply-To: <426832@nixpkgs.nixlore.dev>
References: <426832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426832/commits/cc944d2c5036d58c2c26c44ce960d2ffd4289cad
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfdashboard/-/compare/1.0.0...93255940950ef5bc89cab729c8b977a706f98e0c
---
 .../xfce/applications/xfdashboard/default.nix         | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfdashboard/default.nix b/pkgs/desktops/xfce/applications/xfdashboard/default.nix
index 2e590e4ed8a2..54101465e6c0 100644
--- a/pkgs/desktops/xfce/applications/xfdashboard/default.nix
+++ b/pkgs/desktops/xfce/applications/xfdashboard/default.nix
@@ -2,6 +2,7 @@
   lib,
   mkXfceDerivation,
   clutter,
+  gettext,
   libXcomposite,
   libXinerama,
   libXdamage,
@@ -19,10 +20,16 @@
 mkXfceDerivation {
   category = "apps";
   pname = "xfdashboard";
-  version = "1.0.0";
+  version = "1.0.0-unstable-2025-07-18";
+  # Fix build with gettext 0.25
+  rev = "93255940950ef5bc89cab729c8b977a706f98e0c";
   rev-prefix = "";
 
-  sha256 = "sha256-iC41I0u9id9irUNyjuvRRzSldF3dzRYkaxb/fgptnq4=";
+  sha256 = "sha256-Qv0ASuJF0FzPoeLx2D6/kXkxnOJV7mdAFD6PCk+CMac=";
+
+  nativeBuildInputs = [
+    gettext
+  ];
 
   buildInputs = [
     clutter
