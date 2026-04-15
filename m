From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp: Mark broken on big-endian
Date: Wed, 15 Apr 2026 16:43:28 +0000
Message-ID: <510351.patch.914212f8ebe5@nixpkgs.nixlore.dev>
In-Reply-To: <510351@nixpkgs.nixlore.dev>
References: <510351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510351/commits/914212f8ebe5a888eafb7f1deceee404f0a98d32
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been reported upstream since 3.0 RC1, 2024-12-06.
---
 pkgs/applications/graphics/gimp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 46bc75557ef2..26ab57b51e9e 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -370,6 +370,9 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ jtojnar ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
+    # Build invokes built binary to convert assets, binary hangs during plugin loading on big-endian platforms (s390x, ppc64)
+    # https://gitlab.gnome.org/GNOME/gimp/-/issues/12522
+    broken = stdenv.hostPlatform.isBigEndian;
     mainProgram = "gimp";
   };
 })
