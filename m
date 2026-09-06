From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrar: 7.2.6 -> 7.2.7
Date: Sun, 06 Sep 2026 00:50:57 +0000
Message-ID: <560373.patch.b849c13a1458@nixpkgs.nixlore.dev>
In-Reply-To: <560373@nixpkgs.nixlore.dev>
References: <560373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560373/commits/b849c13a145849bec182c3be7fca922ff9676b22
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport reason: 7.2.7 carries the WinRAR 7.23 security fixes:
- CVE-2026-14191: out-of-bounds heap write in the RAR5 recovery volume
  parser (RecVolumes5::ReadHeader, recvol5.cpp)
- symbolic link pointing outside of the destination folder could be
  created even without -ola (extinfo.cpp)

Changelog: https://www.rarlab.com/rarnew.htm

(cherry picked from commit 96ffdab3729e3532081d34f8826e1cd519f7350d)
Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/un/unrar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unrar/package.nix b/pkgs/by-name/un/unrar/package.nix
index 5d4eebee8bd4..8023aefa4ae7 100644
--- a/pkgs/by-name/un/unrar/package.nix
+++ b/pkgs/by-name/un/unrar/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unrar";
-  version = "7.2.6";
+  version = "7.2.7";
 
   src = fetchzip {
     url = "https://www.rarlab.com/rar/unrarsrc-${finalAttrs.version}.tar.gz";
     stripRoot = false;
-    hash = "sha256-rYW8ytF/eyhlgmQugbPXSyaQOPu+UmP6A6xmKh80iuE=";
+    hash = "sha256-X0MOIbsIL5iczClCLSj8UX0ofLHBu1Asap4EKKbLVnw=";
   };
 
   sourceRoot = finalAttrs.src.name;
