From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] networkmanager-sstp: 1.3.2 -> 1.3.3
Date: Mon, 07 Dec 2026 10:12:13 +0000
Message-ID: <598690.patch.645ce6b58640@nixpkgs.nixlore.dev>
In-Reply-To: <598690@nixpkgs.nixlore.dev>
References: <598690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598690/commits/645ce6b58640c8c41f5d627c5b839f0cea70951e
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/GNOME/network-manager-sstp/-/raw/release-1.3.3/NEWS

diff: https://gitlab.gnome.org/GNOME/network-manager-sstp/-/compare/release-1.3.2...release-1.3.3
---
 .../ne/networkmanager-sstp/package.nix        | 23 +++++++------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-sstp/package.nix b/pkgs/by-name/ne/networkmanager-sstp/package.nix
index 494a90d9dd76..ffbc28f98cbf 100644
--- a/pkgs/by-name/ne/networkmanager-sstp/package.nix
+++ b/pkgs/by-name/ne/networkmanager-sstp/package.nix
@@ -2,8 +2,7 @@
   stdenv,
   lib,
   autoreconfHook,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitLab,
   file,
   glib,
   gnome,
@@ -22,23 +21,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "NetworkManager-sstp";
-  version = "1.3.2";
+  version = "1.3.3";
   name = "${finalAttrs.pname}${lib.optionalString withGnome "-gnome"}-${finalAttrs.version}";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/${finalAttrs.pname}/${lib.versions.majorMinor finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-zd+g86cZLyibLhYLal6XzUb9wFu7kHROp0KzRM95Qng=";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "network-manager-sstp";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-kndEp68rPWZsqRdkyEQk0iysORUoD5zEot8FIa6Kdug=";
   };
 
-  patches = [
-    # CVE-2026-91838: quote the profile values that reach the pppd `pty` shell command
-    # https://gitlab.gnome.org/GNOME/network-manager-sstp/-/merge_requests/60
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/network-manager-sstp/-/commit/4b61bab805b779b68918846fa7b76c6e68737f95.patch";
-      hash = "sha256-CvSAbRXQ8EGf8BTFg2CfJvnYgUoyCFkqYiteG9o7z10=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     file
