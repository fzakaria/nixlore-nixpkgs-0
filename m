From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] asciidoc: switch from replace to replace-fail and replace-warn
Date: Sun, 03 May 2026 15:23:03 +0000
Message-ID: <516135.patch.ccdcfcda3238@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/ccdcfcda3238480799b0ae642b8293b8fee07fa9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciidoc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asciidoc/package.nix b/pkgs/by-name/as/asciidoc/package.nix
index 5aee5a2d9108..b7f9a40f5fb9 100644
--- a/pkgs/by-name/as/asciidoc/package.nix
+++ b/pkgs/by-name/as/asciidoc/package.nix
@@ -287,14 +287,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   + ''
     # Fix tests
     for f in $(grep -R --files-with-matches "2002-11-25") ; do
-      substituteInPlace $f --replace "2002-11-25" "1980-01-02"
-      substituteInPlace $f --replace "00:37:42" "00:00:00"
+      substituteInPlace $f --replace-fail "2002-11-25" "1980-01-02"
+      substituteInPlace $f --replace-warn "00:37:42" "00:00:00"
     done
   ''
   + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
     # We want to use asciidoc from the build platform to build the documentation.
     substituteInPlace Makefile.in \
-      --replace "python3 -m asciidoc.a2x" "${buildPackages.asciidoc}/bin/a2x"
+      --replace-fail "python3 -m asciidoc.a2x" "${buildPackages.asciidoc}/bin/a2x"
   '';
 
   build-system = with python3.pythonOnBuildForHost.pkgs; [ setuptools ];
