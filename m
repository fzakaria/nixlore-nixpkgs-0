From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] innoextract: use mold over ld.gold
Date: Thu, 10 Dec 2026 17:36:01 +0000
Message-ID: <600436.patch.74737d06e946@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/74737d06e946ba4480c05987befa5dd4134c9576
X-GitHub-Login: bfortz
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
