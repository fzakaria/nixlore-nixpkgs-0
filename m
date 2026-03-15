From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] czkawka: fix startup on X11
Date: Sun, 15 Mar 2026 02:41:20 +0000
Message-ID: <499969.patch.2ca8a022cf5d@nixpkgs.nixlore.dev>
In-Reply-To: <499969@nixpkgs.nixlore.dev>
References: <499969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499969/commits/2ca8a022cf5dbeea83b0fa9057b67a956a1fa992
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cz/czkawka/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
index 2c7743971002..8908fe329a2d 100644
--- a/pkgs/by-name/cz/czkawka/package.nix
+++ b/pkgs/by-name/cz/czkawka/package.nix
@@ -10,7 +10,11 @@
   gobject-introspection,
   gtk4,
   libglvnd,
+  libx11,
+  libxcursor,
+  libxi,
   libxkbcommon,
+  libxrandr,
   pango,
   pkg-config,
   rustPlatform,
@@ -86,6 +90,10 @@ let
         lib.makeLibraryPath [
           fontconfig
           libglvnd
+          libx11
+          libxcursor
+          libxi
+          libxrandr
           libxkbcommon
           wayland
         ]
