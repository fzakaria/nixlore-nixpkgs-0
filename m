From: "Alice Liddell" <rinslolss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seamonkey: init at 2.53.23
Date: Thu, 16 Apr 2026 21:11:13 +0000
Message-ID: <510712.patch.a3ae4b6100ad@nixpkgs.nixlore.dev>
In-Reply-To: <510712@nixpkgs.nixlore.dev>
References: <510712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510712/commits/a3ae4b6100adbbf50be782e1c3113b0f7a570c58
X-GitHub-Login: petalmaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 maintainers/maintainer-list.nix       |  6 +++---
 pkgs/by-name/se/seamonkey/package.nix | 28 ++++++++++++++++++---------
 2 files changed, 22 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ffe964b2e8c6..5a05af8d5af1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22769,9 +22769,9 @@
     name = "Redhawk";
   };
   redhood = {
-     name = "Alice Liddell";
-     github = "petalmaya";
-     githubId = "258934709";
+    name = "Alice Liddell";
+    github = "petalmaya";
+    githubId = 258934709;
   };
   redianthus = {
     github = "redianthus";
diff --git a/pkgs/by-name/se/seamonkey/package.nix b/pkgs/by-name/se/seamonkey/package.nix
index 31bef8245030..114a96b9cce2 100644
--- a/pkgs/by-name/se/seamonkey/package.nix
+++ b/pkgs/by-name/se/seamonkey/package.nix
@@ -6,7 +6,14 @@
   gtk2,
   gdk-pixbuf,
   dbus-glib,
-  xorg,
+  libx11,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxi,
+  libxrender,
+  libxt,
   libpulseaudio,
   libGL,
   pango,
@@ -21,6 +28,9 @@ stdenv.mkDerivation rec {
   pname = "seamonkey";
   version = "2.53.23";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # Upstream requires highly deprecated build tools to compile from source
   src = fetchurl {
     url = "https://archive.seamonkey-project.org/releases/${version}/linux-x86_64/en-US/seamonkey-${version}.en-US.linux-x86_64.tar.bz2";
@@ -43,14 +53,14 @@ stdenv.mkDerivation rec {
     pango
     freetype
     fontconfig
-    xorg.libXi
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXrender
-    xorg.libXcomposite
-    xorg.libXext
-    xorg.libX11
-    xorg.libXt
+    libxi
+    libxcursor
+    libxdamage
+    libxrender
+    libxcomposite
+    libxext
+    libx11
+    libxt
   ];
 
   installPhase = ''
