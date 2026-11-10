From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.xf86-video-scfb: restrict to FreeBSD
Date: Tue, 10 Nov 2026 21:09:16 +0000
Message-ID: <586404.patch.bee0dbaeb55e@nixpkgs.nixlore.dev>
In-Reply-To: <586404@nixpkgs.nixlore.dev>
References: <586404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586404/commits/bee0dbaeb55e98f454226fb4d5264c4df55ae48d
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/os-specific/bsd/freebsd/pkgs/xf86-video-scfb.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/xf86-video-scfb.nix b/pkgs/os-specific/bsd/freebsd/pkgs/xf86-video-scfb.nix
index fbdae5df0c29..2733d57eb698 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/xf86-video-scfb.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/xf86-video-scfb.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchFromGitHub,
   xorg-server,
@@ -20,4 +21,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ xorg-server ];
   nativeBuildInputs = [ pkg-config ];
+
+  meta.platforms = lib.platforms.freebsd;
 }
