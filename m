From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jdupes: 1.28.0 -> 1.29.0
Date: Sat, 16 Aug 2025 13:32:00 +0000
Message-ID: <434233.patch.5bceb20f3b25@nixpkgs.nixlore.dev>
In-Reply-To: <434233@nixpkgs.nixlore.dev>
References: <434233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434233/commits/5bceb20f3b251709b864ef89ad9ed83ef9b38c2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/jbruchon/jdupes/compare/v1.28.0...v1.29.0
Release: https://codeberg.org/jbruchon/jdupes/releases/tag/v1.29.0
Changelog: https://codeberg.org/jbruchon/jdupes/src/branch/master/CHANGES.txt
---
 pkgs/by-name/jd/jdupes/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jd/jdupes/package.nix b/pkgs/by-name/jd/jdupes/package.nix
index f630bcd8b926..a49d0c6c84c8 100644
--- a/pkgs/by-name/jd/jdupes/package.nix
+++ b/pkgs/by-name/jd/jdupes/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jdupes";
-  version = "1.28.0";
+  version = "1.29.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "jbruchon";
     repo = "jdupes";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jRjVuN/FNDpKB+Ibi+Mkm+WhB16cz9c33dOOeiPdgr8=";
+    hash = "sha256-ddl1GCA96j5H6C9KTtJudQ4wSUeOGA6p4P8JPbsVr9o=";
     # Unicode file names lead to different checksums on HFS+ vs. other
     # filesystems because of unicode normalisation. The testdir
     # directories have such files and will be removed.
@@ -27,6 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
+    # don't link with ../libjodycode
+    "IGNORE_NEARBY_JC=1"
+    # link with system libjodycode (this case is erroneously missing in v1.29.0)
+    "LDFLAGS_EXTRA=-ljodycode"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "ENABLE_DEDUPE=1"
