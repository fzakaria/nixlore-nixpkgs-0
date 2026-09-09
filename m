From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-ffmpeg: disable more big and unused dependencies
Date: Wed, 09 Sep 2026 23:34:37 +0000
Message-ID: <561761.patch.5924c18d1226@nixpkgs.nixlore.dev>
In-Reply-To: <561761@nixpkgs.nixlore.dev>
References: <561761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561761/commits/5924c18d12266d4fd1c600662871ec5cf6513333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index 6cda05f72f73..9890bf0879a9 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -18,8 +18,14 @@ in
   };
   buildFfplay = false; # requires SDL2 which gets disabled
   buildFfprobe = true; # required by various programs like Immich
-  withSamba = false; # samba is rather big and unused
+
+  # dependencies with big closure sizes that are not enabled by upstream in
+  # https://github.com/jellyfin/jellyfin-ffmpeg/tree/jellyfin/builder/scripts.d
+  withFrei0r = false;
+  withRav1e = false;
+  withSamba = false;
   withSdl2 = false;
+  withWhisper = false;
 }).overrideAttrs
   (old: {
     pname = "jellyfin-ffmpeg";
