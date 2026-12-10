From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] innoextract: use mold over ld.gold
Date: Thu, 10 Dec 2026 08:54:30 +0000
Message-ID: <600239.patch.47bcb1776c73@nixpkgs.nixlore.dev>
In-Reply-To: <600239@nixpkgs.nixlore.dev>
References: <600239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600239/commits/47bcb1776c737fc7fb619c1e1df2418a0ba033b8
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package's preference is mold > lld > ld.gold > ld.bfd. Gold is
deprecated, so use the preferred linker instead (mold).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/in/innoextract/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index 365a1745966a..e0dee4e21768 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -7,6 +7,7 @@
   boost188,
   xz,
   libiconv,
+  mold,
   withGog ? false,
   unar ? null,
   unstableGitUpdater,
@@ -37,8 +38,11 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     cmake
     makeWrapper
+    mold
   ];
 
+  cmakeFlags = [ (lib.cmakeFeature "USE_LD" "mold") ];
+
   strictDeps = true;
 
   # we need unar to for multi-archive extraction
