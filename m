From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwm: fix build with autoconf-2.72
Date: Thu, 14 Aug 2025 17:53:53 +0000
Message-ID: <433745.patch.5cbaaede1463@nixpkgs.nixlore.dev>
In-Reply-To: <433745@nixpkgs.nixlore.dev>
References: <433745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433745/commits/5cbaaede1463a347912915980a9f2947e499db7c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/jwm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index a307f359dd94..7a034b8ea642 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -66,6 +66,10 @@ stdenv.mkDerivation rec {
     xorgproto
   ];
 
+  postPatch = ''
+    sed -i '/AM_ICONV/i AC_CONFIG_MACRO_DIRS([m4])' configure.ac
+  '';
+
   preConfigure = "NOCONFIGURE=1 ./autogen.sh";
 
   enableParallelBuilding = true;
