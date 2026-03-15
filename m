From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.buildOctavePackage: do not fail passthru.tests for XFAILing tests
Date: Sun, 15 Mar 2026 19:30:37 +0000
Message-ID: <500186.patch.31069ea0ce2d@nixpkgs.nixlore.dev>
In-Reply-To: <500186@nixpkgs.nixlore.dev>
References: <500186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500186/commits/31069ea0ce2d24e78486b0eec6f803b5763e3995
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Failure Summary can be produced when all tests either pass or XFAIL.
In this case, the package's testsuite should succeed.
We will now match on a non-zero number of packages that fail.
---
 pkgs/development/interpreters/octave/run-pkg-test.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/octave/run-pkg-test.nix b/pkgs/development/interpreters/octave/run-pkg-test.nix
index fccf397b41db..a40e7fc63772 100644
--- a/pkgs/development/interpreters/octave/run-pkg-test.nix
+++ b/pkgs/development/interpreters/octave/run-pkg-test.nix
@@ -17,7 +17,7 @@ runCommand "${package.name}-pkg-test"
   }
   ''
     { octave-cli --eval 'pkg test ${package.pname}' || touch FAILED_ERRCODE; } \
-      |& tee >( grep --quiet '^Failure Summary:$' && touch FAILED_OUTPUT || : ; cat >/dev/null )
+      |& tee >( grep --quiet -P '^\s*FAIL\s*[1-9]\d*$' && touch FAILED_OUTPUT || : ; cat >/dev/null )
     if [[ -f FAILED_ERRCODE ]]; then
       echo >&2 "octave-cli returned with non-zero exit code."
       false
