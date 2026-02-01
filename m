From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_3: soup-init: Use libdl instead of gmodule in soup2_is_loaded
Date: Sun, 01 Feb 2026 05:38:36 +0000
Message-ID: <485848.patch.fbbd5ee387c9@nixpkgs.nixlore.dev>
In-Reply-To: <485848@nixpkgs.nixlore.dev>
References: <485848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485848/commits/fbbd5ee387c963e87157f0a89395a708a4d5f8c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream MR:
https://gitlab.gnome.org/GNOME/libsoup/-/merge_requests/475.

This patch made it onto Debian's libsoup-3.6.5-3. More context:
https://bugs.debian.org/1109685.

(cherry picked from commit f8dcea1c811458703954317042d856cd04bb536b)
---
 pkgs/development/libraries/libsoup/3.x.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index 0611a148e706..bc1c1c548929 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  fetchpatch,
   glib,
   meson,
   ninja,
@@ -37,6 +38,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-aJF2Wqw+lJAXlFw+rr2MyCFt93JFbcn0YJdvvbetojQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "soup-init-use-libdl-instead-of-gmodule-in-soup2_is_loaded.patch";
+      url = "https://gitlab.gnome.org/GNOME/libsoup/-/commit/2316e56a5502ac4c41ef4ff56a3266e680aca129.patch";
+      hash = "sha256-6TOM6sygVPpBWjTNgFG37JFbJDl0t2f9Iwidvh/isa4=";
+    })
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];
