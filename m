From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libdigidocpp: fix INTERFACE_INCLUDE_DIRECTORIES path in cmake file
Date: Sun, 03 Aug 2025 19:58:58 +0000
Message-ID: <430734.patch.b53978464eba@nixpkgs.nixlore.dev>
In-Reply-To: <430734@nixpkgs.nixlore.dev>
References: <430734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430734/commits/b53978464eba15376a1d728bc12b9f8e9b272415
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used by qdigidoc 4.8.0 and points to the lib output, but needs
to point to the dev output.

(cherry picked from commit ac6331ad51badd1e8922618347c1f96b1fdf2368)
---
 pkgs/by-name/li/libdigidocpp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libdigidocpp/package.nix b/pkgs/by-name/li/libdigidocpp/package.nix
index e314cd04e524..c48e82aff3ad 100644
--- a/pkgs/by-name/li/libdigidocpp/package.nix
+++ b/pkgs/by-name/li/libdigidocpp/package.nix
@@ -59,6 +59,13 @@ stdenv.mkDerivation rec {
   # `-L${libtool.lib}/lib -ltdl` for `CMAKE_DL_LIBS`, but that's a world rebuild.
   env.NIX_LDFLAGS = "-L${libtool.lib}/lib";
 
+  # Prevent cmake from creating a file that sets INTERFACE_INCLUDE_DIRECTORIES to the wrong location,
+  # causing downstream build failures.
+  postFixup = ''
+    sed '/^  INTERFACE_INCLUDE_DIRECTORIES/s|"[^"]*/include"|"${placeholder "dev"}/include"|' \
+      -i "$dev"/lib/cmake/libdigidocpp/libdigidocpp-config.cmake
+  '';
+
   meta = with lib; {
     description = "Library for creating DigiDoc signature files";
     mainProgram = "digidoc-tool";
