From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] libglycin: Split outputs
Date: Sun, 18 Jan 2026 17:57:12 +0000
Message-ID: <481377.patch.20db24b45f57@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/20db24b45f576b5ed8c64fb8da3f6f88ea72d060
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid pulling in headers, and prepare for setup hook.
---
 pkgs/by-name/li/libglycin/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 0ee2b5a82b9b..85036a505e75 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -29,6 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libglycin";
   version = "2.0.7";
 
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
@@ -84,6 +90,11 @@ stdenv.mkDerivation (finalAttrs: {
       build-aux/crates-version.py
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript =
       let
