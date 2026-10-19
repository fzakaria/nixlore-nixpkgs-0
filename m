From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-sstp: fix CVE-2026-91838, drop knownVulnerabilities
Date: Mon, 19 Oct 2026 09:44:14 +0000
Message-ID: <575922.patch.d17b6cb75f19@nixpkgs.nixlore.dev>
In-Reply-To: <575922@nixpkgs.nixlore.dev>
References: <575922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575922/commits/d17b6cb75f19dd3ef240e7147c16665f1b2eb316
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the upstream fix from GNOME/network-manager-sstp!60, which quotes
the profile values that reach the pppd `pty` shell command.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ne/networkmanager-sstp/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-sstp/package.nix b/pkgs/by-name/ne/networkmanager-sstp/package.nix
index e394ba6ba658..9e73522e7b94 100644
--- a/pkgs/by-name/ne/networkmanager-sstp/package.nix
+++ b/pkgs/by-name/ne/networkmanager-sstp/package.nix
@@ -3,6 +3,7 @@
   lib,
   autoreconfHook,
   fetchurl,
+  fetchpatch,
   file,
   glib,
   gnome,
@@ -29,6 +30,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-zd+g86cZLyibLhYLal6XzUb9wFu7kHROp0KzRM95Qng=";
   };
 
+  patches = [
+    # CVE-2026-91838: quote the profile values that reach the pppd `pty` shell command
+    # https://gitlab.gnome.org/GNOME/network-manager-sstp/-/merge_requests/60
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/network-manager-sstp/-/commit/4b61bab805b779b68918846fa7b76c6e68737f95.patch";
+      hash = "sha256-CvSAbRXQ8EGf8BTFg2CfJvnYgUoyCFkqYiteG9o7z10=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     file
@@ -78,9 +88,6 @@ stdenv.mkDerivation rec {
   meta = {
     description = "NetworkManager's sstp plugin";
     inherit (networkmanager.meta) maintainers teams platforms;
-    knownVulnerabilities = [
-      "CVE-2026-91838"
-    ];
     license = lib.licenses.gpl2Plus;
   };
 }
