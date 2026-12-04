From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mercurial: drop obsolete distutils substitution in tests
Date: Fri, 04 Dec 2026 00:57:29 +0000
Message-ID: <597285.patch.a1941e0fefa1@nixpkgs.nixlore.dev>
In-Reply-To: <597285@nixpkgs.nixlore.dev>
References: <597285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597285/commits/a1941e0fefa121450bcc5f36ffb38b081f7364dd
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests/hghave.py no longer references distutils, so the --replace-fail
substitution aborted the passthru test derivation before any test ran.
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
