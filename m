From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Term-ReadLine-Gnu: fix compilation with Gcc15
Date: Thu, 01 Jan 2026 15:11:50 +0000
Message-ID: <475914.patch.89fad1ce7b52@nixpkgs.nixlore.dev>
In-Reply-To: <475914@nixpkgs.nixlore.dev>
References: <475914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475914/commits/89fad1ce7b529a82121c04d8d0b56487a94e703c
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project uses a list of function pointers that make Gcc15 unhappy
because it thinks it is performing an incompatible pointer conversion.

Thankfully upstream has already adopted a patch for this last year but
that doesn't seem to be part of a released version (yet).
---
 pkgs/top-level/perl-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ed0ebb923fcf..be63388e452e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -32950,6 +32950,12 @@ with self;
       url = "mirror://cpan/authors/id/H/HA/HAYASHI/Term-ReadLine-Gnu-1.46.tar.gz";
       hash = "sha256-sTgyEy5QNmw0/qwSzoKDfAqds0ylMK5dJ9uXz5yWTHs=";
     };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/hirooih/perl-trg/commit/90ebd3f65652484994c838f5dc62944aee67a2a0.patch";
+        sha256 = "sha256-FRlzpGfuUT43MABk8AYeLkCy1uiIEu7JjJy9HziR8BA=";
+      })
+    ];
     buildInputs = [
       pkgs.readline
       pkgs.ncurses
