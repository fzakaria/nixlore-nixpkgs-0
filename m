From: =?utf-8?q?Gabriel_Ostroluck=C3=BD?= <gadelat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bazarr: Add missing webrtcvad dependency
Date: Thu, 04 Dec 2025 00:33:36 +0000
Message-ID: <467661.patch.583284b6b081@nixpkgs.nixlore.dev>
In-Reply-To: <467661@nixpkgs.nixlore.dev>
References: <467661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467661/commits/583284b6b081be6a6c0722a3f83538019f8e7e3f
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This improves reliability of subtitle auto syncing mechanism. In Nix package, because of this missing dependency bazarr/ffsubsync had to fall back to less reliable audiotok algorithm for analyzing the audio layer of video files.

See https://github.com/morpheus65535/bazarr/blob/v1.5.3/bazarr/subtitles/tools/subsyncer.py#L25-L30
---
 pkgs/by-name/ba/bazarr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index 1d4e0db9b8d0..84d4445c5f64 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
       ps.pillow
       ps.setuptools
       ps.psycopg2
+      ps.webrtcvad
     ]))
   ]
   ++ runtimeProgDeps;
