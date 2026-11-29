From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add dependencies required for Remote Play Together to work
Date: Sun, 29 Nov 2026 16:15:15 +0000
Message-ID: <595105.patch.18111a9c30ee@nixpkgs.nixlore.dev>
In-Reply-To: <595105@nixpkgs.nixlore.dev>
References: <595105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595105/commits/18111a9c30eee8cf3f6097e432552ee572373300
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #595072, supersedes #582780.

(cherry picked from commit 25ecf64b4b71873c00c80f0c4fc3362f6e8bbba0)
---
 pkgs/by-name/st/steam/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 7d1f16ed2ae8..0048f5a73d0a 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -59,6 +59,10 @@ let
             networkmanager # not documented, used for network status things in Big Picture
             libcap # not documented, required by srt-bwrap
 
+            # not documented, used by Remote Play Together client (~/.steam/bin64/streaming_client)
+            libxtst
+            libvdpau
+
             # crashes on startup if it can't find libx11 locale files
             (pkgs.runCommand "xorg-locale" { } ''
               mkdir -p $out
