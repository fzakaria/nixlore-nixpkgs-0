From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: move some things to 64-bit only
Date: Sun, 29 Nov 2026 15:57:01 +0000
Message-ID: <595097.patch.87c650a7db0f@nixpkgs.nixlore.dev>
In-Reply-To: <595097@nixpkgs.nixlore.dev>
References: <595097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595097/commits/87c650a7db0ff9009728298927098f61b0c29edc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the client is properly 64-bit, we don't need to build this
on i686 anymore, so stop doing that.

(cherry picked from commit 6a71de402e9cf5fce87ba045c61a5f5b8a1b310b)
---
 pkgs/by-name/st/steam/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 37c21ea98dab..7d1f16ed2ae8 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -56,6 +56,9 @@ let
             xz
             zenity
 
+            networkmanager # not documented, used for network status things in Big Picture
+            libcap # not documented, required by srt-bwrap
+
             # crashes on startup if it can't find libx11 locale files
             (pkgs.runCommand "xorg-locale" { } ''
               mkdir -p $out
@@ -79,11 +82,6 @@ let
             libudev0-shim
             libva
             vulkan-loader
-
-            networkmanager
-            # not documented, used for network status things in Big Picture
-            # FIXME: figure out how to only build libnm?
-            libcap # not documented, required by srt-bwrap
           ]
           ++ extraLibraries pkgs;
 
