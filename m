From: =?utf-8?q?Diego_Esteban_Concepci=C3=B3n?= <git@dieg.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: add libraries needed for Remote Play Together to Steam environment
Date: Tue, 03 Nov 2026 18:29:46 +0000
Message-ID: <582780.patch.e6b00633c46a@nixpkgs.nixlore.dev>
In-Reply-To: <582780@nixpkgs.nixlore.dev>
References: <582780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582780/commits/e6b00633c46a7c16d63d1866885f1874ab23b049
X-GitHub-Login: decromo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 37c21ea98dab..79476c20c47e 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -84,6 +84,10 @@ let
             # not documented, used for network status things in Big Picture
             # FIXME: figure out how to only build libnm?
             libcap # not documented, required by srt-bwrap
+
+            # not documented, needed for Remote Play Together
+            libxtst
+            libvdpau
           ]
           ++ extraLibraries pkgs;
 
