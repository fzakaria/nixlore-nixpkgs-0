From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pappl: test resource generation in install check
Date: Tue, 08 Dec 2026 18:42:17 +0000
Message-ID: <599528.patch.27e3d0a56119@nixpkgs.nixlore.dev>
In-Reply-To: <599528@nixpkgs.nixlore.dev>
References: <599528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599528/commits/27e3d0a56119a7462f4098fa4be144e94ca4bc31
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the previous `--help` test was misleading because the script
we're testing *doesn't* implement a `--help` flag. It was passed to the
underlying `sed` command verbatim, which displayed its own help text.
That doesn't work the way we expect on Darwin, so we replace the install
check with something that exercises resource generation.

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: I8fc32622f3b4e8f5522d01e22f69c8576a6a6964
---
 pkgs/by-name/pa/pappl/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pappl/package.nix b/pkgs/by-name/pa/pappl/package.nix
index 585da56cc9ca..05d85b22675e 100644
--- a/pkgs/by-name/pa/pappl/package.nix
+++ b/pkgs/by-name/pa/pappl/package.nix
@@ -84,7 +84,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
   installCheckPhase = ''
-    $out/bin/pappl-makeresheader --help
+    # pappl-makeresheader takes filenames, not --help.
+    printf 'PAPPL resource\n' > install-check.txt
+    "$out/bin/pappl-makeresheader" install-check.txt > install-check.h
+    printf '%s\n' \
+      '/* install-check.txt */' \
+      'static const char * const install_check_txt =' \
+      '"PAPPL resource\n"' \
+      ';' | diff -u - install-check.h
   '';
 
   enableParallelBuilding = true;
