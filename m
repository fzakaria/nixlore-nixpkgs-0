From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] nordic: remove broken symlinks
Date: Sun, 10 Aug 2025 11:52:03 +0000
Message-ID: <432504.patch.a3bf1ae457c5@nixpkgs.nixlore.dev>
In-Reply-To: <432504@nixpkgs.nixlore.dev>
References: <432504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432504/commits/a3bf1ae457c5c3b4bf03c2d1f6cfd8d4f913c600
X-GitHub-Login: Sean-on-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98b05e942d4649e9d97dada99c93ed6f18d32bf1)
---
 pkgs/data/themes/nordic/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index acd2651e5609..071b18e3a7ba 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -92,9 +92,6 @@ stdenvNoCC.mkDerivation rec {
 
   dontWrapQtApps = true;
 
-  # FIXME: https://github.com/EliverLara/Nordic/issues/331
-  dontCheckForBrokenSymlinks = true;
-
   installPhase = ''
     runHook preInstall
 
@@ -146,6 +143,10 @@ stdenvNoCC.mkDerivation rec {
     # each set of duplicates, reducing the installed size in about 53%
     jdupes --quiet --link-soft --recurse $out/share
 
+    # FIXME: https://github.com/EliverLara/Nordic/issues/331
+    echo "Removing broken symlinks ..."
+    find $out -xtype l -print -delete
+
     runHook postInstall
   '';
 
