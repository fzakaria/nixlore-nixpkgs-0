From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaysettings: fix GTK 4.20 build
Date: Fri, 14 Nov 2025 13:04:32 +0000
Message-ID: <461570.patch.7457c976cd42@nixpkgs.nixlore.dev>
In-Reply-To: <461570@nixpkgs.nixlore.dev>
References: <461570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461570/commits/7457c976cd425ebe7deb13ab1546fc39c9699338
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaysettings/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sw/swaysettings/package.nix b/pkgs/by-name/sw/swaysettings/package.nix
index 7922cb18b99b..9a8886a4e4c1 100644
--- a/pkgs/by-name/sw/swaysettings/package.nix
+++ b/pkgs/by-name/sw/swaysettings/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   accountsservice,
   appstream-glib,
   dbus,
@@ -77,6 +78,14 @@ stdenv.mkDerivation rec {
     libadwaita
   ];
 
+  patches = [
+    (fetchpatch2 {
+      name = "gtk-4.20-fix.patch";
+      url = "https://github.com/ErikReider/SwaySettings/commit/e4f3749a053b5fbe0feab93e46d6eba380ee2e58.patch?full_index=1";
+      hash = "sha256-3A0VPAUQ3UjQ2mqR24z5CQ5Tdjw73UzfPz5UUcl/FDA=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs build-aux/meson/postinstall.py
   '';
