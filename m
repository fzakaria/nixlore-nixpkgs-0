From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] canon-cups-ufr2: unpin libtool_1_5
Date: Tue, 22 Sep 2026 17:24:58 +0000
Message-ID: <565940.patch.507e6a2d0254@nixpkgs.nixlore.dev>
In-Reply-To: <565940@nixpkgs.nixlore.dev>
References: <565940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565940/commits/507e6a2d0254c772c9d6a694422a9e673ac9dc3a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was pinned back in b4797eaffc45f360849067549c709295f0c0c1d2, which
was on a much older version. this appears to no longer be necessary:
we've built canon-cups-ufr2 both before and after unpinning this, and
`diffoscope`ing outputs before and after reports no differences besides
self-references in store paths.
---
 pkgs/by-name/ca/canon-cups-ufr2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
index 303eb6ea0052..80d944ebdcd0 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/package.nix
+++ b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
@@ -7,7 +7,7 @@
   unzip,
   autoconf,
   automake,
-  libtool_1_5,
+  libtool,
   makeWrapper,
   cups,
   jbigkit,
@@ -141,7 +141,7 @@ stdenv.mkDerivation rec {
     unzip
     autoconf
     automake
-    libtool_1_5
+    libtool
     pkg-config
   ];
 
