From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] gitg: Switch to girepository-2.0
Date: Sun, 02 Nov 2025 20:05:40 +0000
Message-ID: <457894.patch.fbe4554e23ec@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/fbe4554e23ec11e256fa05dd9d6ac33395a57278
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/libpeas/-/issues/58.

Fix building with libpeas1 (ported to girepository-2.0).
---
 pkgs/by-name/gi/gitg/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gi/gitg/package.nix b/pkgs/by-name/gi/gitg/package.nix
index ebf6f2f21194..60db4a99330a 100644
--- a/pkgs/by-name/gi/gitg/package.nix
+++ b/pkgs/by-name/gi/gitg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   vala,
   pkg-config,
   gtk3,
@@ -38,6 +39,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-NCoxaE2rlnHNNBvT485mWtzuBGDCoIHdxJPNvAMTJTA=";
   };
 
+  patches = [
+    # Switch to girepository-2.0
+    # https://gitlab.gnome.org/GNOME/gitg/-/merge_requests/278
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/gitg/raw/630cf1bdb50ad37fb20b81d76caa8622e7225c58/f/gitg-gir-2.0.patch";
+      hash = "sha256-9pC7wrxWcI1C/8yB5AcaED0RyaVbQzT0Ajuz0TM4hmo=";
+    })
+  ];
+
   nativeBuildInputs = [
     gobject-introspection
     meson
