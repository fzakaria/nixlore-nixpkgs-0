From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "perlPackages.Term-ReadLine-Gnu: fix compilation with Gcc15"
Date: Thu, 01 Jan 2026 18:23:40 +0000
Message-ID: <475982.patch.47eb3a9284ee@nixpkgs.nixlore.dev>
In-Reply-To: <475982@nixpkgs.nixlore.dev>
References: <475982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475982/commits/47eb3a9284eed88c0afa5527c2bf8441da17aee6
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 89fad1ce7b529a82121c04d8d0b56487a94e703c.

No longer needed after package update.
---
 pkgs/top-level/perl-packages.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3ec1dfa070c0..d842e1237650 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -32950,12 +32950,6 @@ with self;
       url = "mirror://cpan/authors/id/H/HA/HAYASHI/Term-ReadLine-Gnu-1.47.tar.gz";
       hash = "sha256-OwesiptJTFCqh6QNzKs/h5uS65UnrA8t7V1HQ9Fmtkk=";
     };
-    patches = [
-      (fetchpatch {
-        url = "https://github.com/hirooih/perl-trg/commit/90ebd3f65652484994c838f5dc62944aee67a2a0.patch";
-        sha256 = "sha256-FRlzpGfuUT43MABk8AYeLkCy1uiIEu7JjJy9HziR8BA=";
-      })
-    ];
     buildInputs = [
       pkgs.readline
       pkgs.ncurses
