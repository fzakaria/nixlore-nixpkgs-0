From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mercurial: drop obsolete distutils substitution in tests
Date: Fri, 04 Dec 2026 02:58:32 +0000
Message-ID: <597308.patch.7da80f3c47f1@nixpkgs.nixlore.dev>
In-Reply-To: <597308@nixpkgs.nixlore.dev>
References: <597308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597308/commits/7da80f3c47f19c239983d9b90d71dbf352e2e0cc
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests/hghave.py no longer references distutils, so the substitution
fails.

This was first fixed in eeef7c4, but then re-added in 098a3ba, probably
by mistake while rebasing.
---
 pkgs/by-name/me/mercurial/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 9f95b0a2bc52..3305e2c18900 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -227,12 +227,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
                     ""
                   }
                 done
-
-                # https://bz.mercurial-scm.org/show_bug.cgi?id=6887
-                # Adding setuptools to the python path is not enough for the distutils
-                # module to be found, so we patch usage directly:
-                substituteInPlace tests/hghave.py \
-                --replace-fail "distutils" "setuptools._distutils"
               '';
 
               # This runs Mercurial _a lot_ of times.
