From: "nani8ot" <github@wiedemer.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: fix discord rich presence by adding dependencie
Date: Wed, 15 Apr 2026 11:16:51 +0000
Message-ID: <510269.patch.3c6d7aad7473@nixpkgs.nixlore.dev>
In-Reply-To: <510269@nixpkgs.nixlore.dev>
References: <510269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510269/commits/3c6d7aad7473c65c53c36451749e6a80f947dcbf
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pypresence is required for jellyfin-mpv-shim's Discord Rich Presence to work.

Co-authored-by: BatteredBunny <ayes2022@protonmail.com>
---
 pkgs/applications/video/jellyfin-mpv-shim/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
index 78b2343ee6dc..72ebac3f7f01 100644
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
@@ -16,6 +16,7 @@
   setuptools,
   tkinter,
   wrapGAppsHook3,
+  pypresence,
 }:
 
 buildPythonApplication rec {
@@ -49,6 +50,9 @@ buildPythonApplication rec {
     # display_mirror dependencies
     jinja2
     pywebview
+
+    # discord rich presence dependencie
+    pypresence
   ];
 
   # override $HOME directory:
