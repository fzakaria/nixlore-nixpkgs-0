From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clapper-unwrapped: disable GL uploader to fix playback crashes
Date: Sat, 21 Nov 2026 23:46:05 +0000
Message-ID: <591524.patch.04fa074449b1@nixpkgs.nixlore.dev>
In-Reply-To: <591524@nixpkgs.nixlore.dev>
References: <591524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591524/commits/04fa074449b1c1d42465673a8490d4aff4d972d6
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clapper-unwrapped/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cl/clapper-unwrapped/package.nix b/pkgs/by-name/cl/clapper-unwrapped/package.nix
index 5e10fd2d4077..55062ce695c0 100644
--- a/pkgs/by-name/cl/clapper-unwrapped/package.nix
+++ b/pkgs/by-name/cl/clapper-unwrapped/package.nix
@@ -70,6 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs --build build-aux/meson/postinstall.py
   '';
 
+  mesonFlags = [
+    # The GL uploader can pass empty caps to GStreamer 1.26+ and abort playback.
+    # https://github.com/Rafostar/clapper/issues/560
+    "-Dgluploader=disabled"
+  ];
+
   preFixup = ''
     mkdir -p $out/share/gsettings-schemas
     # alias clapper-unwrapped schemas to also provide clapper schemas.
