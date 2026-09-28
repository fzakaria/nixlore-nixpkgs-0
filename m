From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] git: don't patch test script shebangs
Date: Mon, 28 Sep 2026 17:43:31 +0000
Message-ID: <567961.patch.27c3b80506b5@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961/commits/27c3b80506b52e8ef7c195c8b0082b2b6a88afc0
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As proven by the need for 945c71b6e5d3 (git: set SHELL_PATH to `sh`, not
`bash`, 2026-09-28), the shebangs in the test scripts aren't actually
used when executing the test scripts.  Instead, the shell that's used is
governed by the options passed to the `make` commands that run the
tests.

Save a few seconds during every git build by skipping the unnecessary
step of patching the shebangs in the 1000+ test scripts.
---
 pkgs/by-name/gi/git/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index feb898bd5068..56eaf458c8cb 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -148,10 +148,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace contrib/credential/libsecret/Makefile \
         --replace-fail 'pkg-config' "$PKG_CONFIG"
   ''
-  + lib.optionalString finalAttrs.doInstallCheck ''
-    # ensure we are using the correct shell when executing the test scripts
-    patchShebangs t/*.sh
-  ''
   + lib.optionalString withSsh ''
     for x in connect.c git-gui/lib/remote_add.tcl ; do
       substituteInPlace "$x" \
