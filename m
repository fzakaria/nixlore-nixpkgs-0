From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spotdl: 4.4.4 -> 4.5.0
Date: Mon, 18 May 2026 05:51:22 +0000
Message-ID: <521452.patch.4450235f52be@nixpkgs.nixlore.dev>
In-Reply-To: <521452@nixpkgs.nixlore.dev>
References: <521452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521452/commits/4450235f52bea0598276fb70402d308eb2127577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spotDL/spotify-downloader/compare/v4.4.4...v4.5.0

Changelog: https://github.com/spotDL/spotify-downloader/releases/tag/v4.5.0
---
 pkgs/by-name/sp/spotdl/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spotdl/package.nix b/pkgs/by-name/sp/spotdl/package.nix
index 7abb861e6d2e..99fb2cd777b4 100644
--- a/pkgs/by-name/sp/spotdl/package.nix
+++ b/pkgs/by-name/sp/spotdl/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "spotdl";
-  version = "4.4.4";
+  version = "4.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spotDL";
     repo = "spotify-downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GKkkYA1Z6YsthIKE8Hf/vKRHU7kPCKabOh28i/JSSOc=";
+    hash = "sha256-u5t8t9NJq+h/ujeLObKDCQG4brTqwdjSDslemmhePdc=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -35,19 +35,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pykakasi
       python-multipart
       python-slugify
-      pytube
       rapidfuzz
       requests
       rich
       soundcloud-v2
       spotipy
+      spotipyfree
       syncedlyrics
       uvicorn
       websockets
       yt-dlp
       ytmusicapi
     ]
-    ++ python-slugify.optional-dependencies.unidecode;
+    ++ python-slugify.optional-dependencies.unidecode
+    ++ yt-dlp.optional-dependencies.default;
 
   nativeCheckInputs = with python3Packages; [
     pyfakefs
