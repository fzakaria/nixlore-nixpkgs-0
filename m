From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cpupower-gui: fix runtime error
Date: Fri, 21 Aug 2026 11:55:23 +0000
Message-ID: <555034.patch.034dd0d85b99@nixpkgs.nixlore.dev>
In-Reply-To: <555034@nixpkgs.nixlore.dev>
References: <555034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555034/commits/034dd0d85b99ff845e13d1243536ba511599b1ae
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpupower-gui/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cp/cpupower-gui/package.nix b/pkgs/by-name/cp/cpupower-gui/package.nix
index bb339176061d..3a380c0956f7 100644
--- a/pkgs/by-name/cp/cpupower-gui/package.nix
+++ b/pkgs/by-name/cp/cpupower-gui/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   fetchpatch,
+  fetchpatch2,
   appstream-glib,
   gettext,
   glib,
@@ -42,6 +43,12 @@ python3Packages.buildPythonApplication rec {
       url = "https://github.com/vagnum08/cpupower-gui/commit/22ea668aa4ecf848149ea4c150aa840a25dc6ff8.patch";
       sha256 = "sha256-Mri7Af1Y79lt2pvZl4DQSvrqSLIJLIjzyXwMPFEbGVI=";
     })
+    # Fixes Python 3.14 compatibility
+    (fetchpatch2 {
+      url = "https://github.com/vagnum08/cpupower-gui/commit/08b076b731a5106e9e72bf02dceb7ed96649ea98.patch";
+      includes = [ "cpupower_gui/cpupower-gui.in" ];
+      hash = "sha256-XjlnK5dOd0fBut5lARjyNuaHEzircTUHfGpwA4xjjHM=";
+    })
   ];
 
   strictDeps = true;
