From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.rarfile: 4.2 -> 4.5
Date: Sun, 06 Sep 2026 02:11:13 +0000
Message-ID: <560393.patch.bad7f20813ed@nixpkgs.nixlore.dev>
In-Reply-To: <560393@nixpkgs.nixlore.dev>
References: <560393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560393/commits/bad7f20813ed581214c0e91912cb6415010e6e0e
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport reason: sabnzbd 5.1.2 requires rarfile >= 4.3 (it calls
rarfile.rar5_s2k at import time, so the service fails to start with
rarfile 4.2). 4.3 through 4.5 also carry security fixes:
- 4.3: disallow extraction outside the extraction path via an existing
  symlink (markokr/rarfile#114)
- 4.4: excessive allocation from an unchecked size field
  (GHSA-v5rw-pq35-5xw4)
- 4.5: unbounded read with comments (GHSA-94vx-95fq-wwvp)

Changelog: https://github.com/markokr/rarfile/blob/v4.5/doc/news.rst

(cherry picked from commit 601183cab00345214a4d15ba1a4bb608558c0bdd)
Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/development/python-modules/rarfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rarfile/default.nix b/pkgs/development/python-modules/rarfile/default.nix
index 255fe5bd30bf..cd5e4f0a6702 100644
--- a/pkgs/development/python-modules/rarfile/default.nix
+++ b/pkgs/development/python-modules/rarfile/default.nix
@@ -15,14 +15,14 @@ assert !useUnrar -> libarchive != null;
 
 buildPythonPackage rec {
   pname = "rarfile";
-  version = "4.2";
+  version = "4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "markokr";
     repo = "rarfile";
     tag = "v${version}";
-    hash = "sha256-ZiwD2LG25fMd4Z+QWsh/x3ceG5QRBH4s/TZDwMnfpNI=";
+    hash = "sha256-QhNzpNKOuBF/QEQ9XBXwKudcq4VqJyN/0chT+9uCcKg=";
   };
 
   prePatch = ''
