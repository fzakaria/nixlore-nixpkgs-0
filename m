From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] magic-vlsi: 8.3.602 -> 8.3.628
Date: Thu, 26 Mar 2026 09:47:18 +0000
Message-ID: <503691.patch.52898be59996@nixpkgs.nixlore.dev>
In-Reply-To: <503691@nixpkgs.nixlore.dev>
References: <503691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503691/commits/52898be599960da44db0ac6d8357c51b78e6cf17
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to latest stable revision to include GDSII and property fixes.
- Disable fortify hardening to prevent "buffer overflow detected" crashes
  caused by long environment strings/paths in Nix.
---
 pkgs/by-name/ma/magic-vlsi/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index 77d4ea616d2c..81db3ab0532c 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -20,16 +20,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magic-vlsi";
-  version = "8.3.602";
+  version = "8.3.628";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = finalAttrs.version;
-    hash = "sha256-jNcuTdBHyVUEvdavIaB2LfMBKhHZkCxFOYyA2kBezqc=";
+    hash = "sha256-Zs9M2UgN+tIty7/DwLKVLjrPZxfd0qpM90F9QjUI6wM=";
     leaveDotGit = true;
   };
 
+  hardeningDisable = [ "fortify" ];
+
   patches = [
     (fetchpatch {
       name = "fix-buffer-overflow-runstats.patch";
