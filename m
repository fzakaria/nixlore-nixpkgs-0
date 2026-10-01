From: "zirancumin" <zirancumin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvi: 7.7.32 -> 7.9.33
Date: Thu, 01 Oct 2026 16:07:28 +0000
Message-ID: <569079.patch.078a0f3e8c93@nixpkgs.nixlore.dev>
In-Reply-To: <569079@nixpkgs.nixlore.dev>
References: <569079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569079/commits/078a0f3e8c936ea25355dcff969d6db7d03de8cf
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvi/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/openvi/package.nix b/pkgs/by-name/op/openvi/package.nix
index f2689ab60824..ba435c565bac 100644
--- a/pkgs/by-name/op/openvi/package.nix
+++ b/pkgs/by-name/op/openvi/package.nix
@@ -5,29 +5,19 @@
   pkg-config,
   ncurses,
   perl,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvi";
-  version = "7.7.32";
+  version = "7.9.33";
 
   src = fetchFromGitHub {
     owner = "johnsonjh";
     repo = "OpenVi";
     tag = finalAttrs.version;
-    hash = "sha256-kLULaKEefMpNLANnVdWAZeH+2KY5gEWGce6vJ/R7HAI=";
+    hash = "sha256-TGljDbQZw8s+9W+otmpI6MdupRuKSDi4GBFHz+nmLdg=";
   };
 
-  patches = [
-    # fix build w/ glibc 2.42 (https://github.com/johnsonjh/OpenVi/pull/46)
-    (fetchpatch {
-      url = "https://github.com/johnsonjh/OpenVi/commit/67c76961f512bfe95616fe25b32928db0aab9326.patch";
-      hash = "sha256-GOair/unxROEPvtTekGuKacKwOctPyoRdvilqdVLjrY=";
-      excludes = [ "ChangeLog" ];
-    })
-  ];
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
