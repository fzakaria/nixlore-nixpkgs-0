From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tartube: use `yt-dlp` instead of `youtube-dl`
Date: Sat, 14 Nov 2026 08:30:24 +0000
Message-ID: <588018.patch.94154524ed72@nixpkgs.nixlore.dev>
In-Reply-To: <588018@nixpkgs.nixlore.dev>
References: <588018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588018/commits/94154524ed72bf4caa45ffa4ffc3998fe6ee6055
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tartube/package.nix | 4 ++--
 pkgs/top-level/all-packages.nix     | 1 -
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tartube/package.nix b/pkgs/by-name/ta/tartube/package.nix
index 1a46c00ca02a..fec79807d1fe 100644
--- a/pkgs/by-name/ta/tartube/package.nix
+++ b/pkgs/by-name/ta/tartube/package.nix
@@ -8,7 +8,7 @@
   pango,
   python3Packages,
   wrapGAppsHook3,
-  youtube-dl,
+  yt-dlp,
   glib,
   ffmpeg,
   aria2,
@@ -70,7 +70,7 @@ python3Packages.buildPythonApplication rec {
     "--prefix"
     "PATH"
     ":"
-    (lib.makeBinPath [ youtube-dl ])
+    (lib.makeBinPath [ yt-dlp ])
   ];
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a74534c82e4a..97dacc24dd32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2648,7 +2648,6 @@ with pkgs;
   subzerod = with python3Packages; toPythonApplication subzerod;
 
   tartube-yt-dlp = tartube.override {
-    youtube-dl = yt-dlp;
   };
 
   buildTeleport = callPackage ../build-support/teleport { };
