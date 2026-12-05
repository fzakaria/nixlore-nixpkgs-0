From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mercurial: drop obsolete distutils substitution in tests
Date: Sat, 05 Dec 2026 14:55:52 +0000
Message-ID: <597956.patch.32536403f0e9@nixpkgs.nixlore.dev>
In-Reply-To: <597956@nixpkgs.nixlore.dev>
References: <597956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597956/commits/32536403f0e97f6f1baed03da5f409ca0e35adb3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests/hghave.py no longer references distutils, so the substitution
fails.

This was first fixed in eeef7c4, but then re-added in 098a3ba, probably
by mistake while rebasing.

(cherry picked from commit 7fd8d31532a2234429a87e5498fb5c319388cf34)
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
