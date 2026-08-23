From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-ffmpeg: reduce closure size
Date: Sun, 23 Aug 2026 21:28:12 +0000
Message-ID: <555862.patch.f0bbf6065ee0@nixpkgs.nixlore.dev>
In-Reply-To: <555862@nixpkgs.nixlore.dev>
References: <555862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555862/commits/f0bbf6065ee0779a042acebaa18b361a496af9f9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before: 1.43 GiB
After: 1.13 GiB
---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index e6afd9c8c03e..6cda05f72f73 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -16,6 +16,10 @@ in
     tag = "v${version}";
     hash = "sha256-3aPiR4BJrR/5UFKRbrK8IbyW6HN9wC6oTSYKH4Ak4EU=";
   };
+  buildFfplay = false; # requires SDL2 which gets disabled
+  buildFfprobe = true; # required by various programs like Immich
+  withSamba = false; # samba is rather big and unused
+  withSdl2 = false;
 }).overrideAttrs
   (old: {
     pname = "jellyfin-ffmpeg";
