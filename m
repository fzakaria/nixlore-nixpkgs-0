From: "vicgeentor" <github@vicgeentor.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handbrake: fix failing ffmpeg dependency with patch
Date: Thu, 29 Jan 2026 19:32:04 +0000
Message-ID: <485120.patch.ba813f8704dd@nixpkgs.nixlore.dev>
In-Reply-To: <485120@nixpkgs.nixlore.dev>
References: <485120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485120/commits/ba813f8704dd80cb9212e3eadd83665114966b0b
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handbrake/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index d163ce04555f..d0256881eacd 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -15,6 +15,7 @@
   testers,
   runCommand,
   fetchurl,
+  fetchpatch2,
   # Main build tools
   pkg-config,
   autoconf,
@@ -140,6 +141,12 @@ let
           "${src}/contrib/ffmpeg/A28-enable-av1_mf-encoder.patch"
           "${src}/contrib/ffmpeg/A30-qsv-fixed-BT2020-BT709-conversion.patch"
           "${src}/contrib/ffmpeg/A31-Parse-EAC3-Atmos-ComplexityIndex-for-MP4-remuxing.patch"
+
+          # Fixes https://github.com/NixOS/nixpkgs/issues/484121
+          (fetchpatch2 {
+            url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/d8ffec5bf9a2803f55cc0822a97b7815f24bee83";
+            hash = "sha256-lmSI5arShb2/W84FMnSNs3lb6rd5vWdUSzfU8oza0Ic=";
+          })
         ];
       });
 
