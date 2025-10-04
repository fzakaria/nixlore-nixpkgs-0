From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoneminder: fix building against FFmpeg 8.0
Date: Sat, 04 Oct 2025 19:31:39 +0000
Message-ID: <448601.patch.516ddd47be7a@nixpkgs.nixlore.dev>
In-Reply-To: <448601@nixpkgs.nixlore.dev>
References: <448601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448601/commits/516ddd47be7aa6b2e3fbfc73087f02549d654442
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We switch default FFmpeg to 8.0 in commit 130c992 ("ffmpeg: switch
default to ffmpeg_8"), which breaks ZoneMinder. Add a patch to fix it.
---
 pkgs/by-name/zo/zoneminder/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/zo/zoneminder/package.nix b/pkgs/by-name/zo/zoneminder/package.nix
index bd114d7ff130..189bec547916 100644
--- a/pkgs/by-name/zo/zoneminder/package.nix
+++ b/pkgs/by-name/zo/zoneminder/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   fetchurl,
   cmake,
   makeWrapper,
@@ -94,6 +95,13 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # Fix building against FFmpeg 8.0
+    # https://github.com/ZoneMinder/zoneminder/pull/4466
+    (fetchpatch {
+      url = "https://github.com/peat-psuwit/zoneminder/commit/15241687e9ccd97d7866cc7245324472ff6c7f0e.patch";
+      hash = "sha256-DXeoYOMI3Hcpwshg6wiBxaoTPOswLVV3Weq3Mh5Vaw0=";
+    })
+
     ./default-to-http-1dot1.patch
     ./0001-Don-t-use-file-timestamp-in-cache-filename.patch
   ];
