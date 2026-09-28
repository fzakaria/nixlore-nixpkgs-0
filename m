From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] git: use the host's iconv(1) for cross installCheck
Date: Mon, 28 Sep 2026 17:43:33 +0000
Message-ID: <567961.patch.a0097baa1caa@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961/commits/a0097baa1caad7ccbb7cc15f44cf25930148bc12
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

t3434-rebase-i18n checks rebased commit messages against the output of
iconv(1), byte for byte.  When build and host platforms differ but the
tests can still run (e.g. pkgsStatic on x86_64-linux), the iconv(1) on
PATH is the build platform's, so pkgsStatic.gitMinimal compares glibc's
ISO-2022-JP encoder against musl's:

    -$B$O$l$R$[$U(B
    +$B$O(B$B$l(B$B$R(B$B$[(B$B$U(B

Both are valid ISO-2022-JP; musl just returns to ASCII after every
character.  Natively the iconv(1) on PATH already comes from the host
libc, which is why pkgsMusl passes.

The usual way to get a host tool onto PATH is a non-spliced
`pkgsHostHost.foo` in a native*Inputs list, but that doesn't work here:
for cross builds, depsBuildBuild has `buildPackages.stdenv.cc`, which
brings the build glibc's bin/ (and so its iconv) onto PATH ahead of
anything from nativeInstallCheckInputs.  So prepend the host's iconv(1)
to PATH explicitly when cross-compiling.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 68e7a6addcb7..00c19afb8d36 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -29,6 +29,7 @@
   makeWrapper,
   libiconv,
   libiconvReal,
+  pkgsHostHost,
   runtimeShellPackage,
   svnSupport ? false,
   subversionClient,
@@ -506,7 +507,19 @@ stdenv.mkDerivation (finalAttrs: {
       GIT_TEST_INSTALLED=$out/bin
       ${lib.optionalString (!svnSupport) "NO_SVN_TESTS=y"}
     )
-
+  ''
+  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    # Some tests (e.g. t3434) compare the output of iconv(1) byte-for-byte with
+    # Git's own conversions, so they need the iconv(1) that matches the host's
+    # iconv(3), not the build platform's.  For example, glibc and musl encode
+    # ISO-2022-JP differently, though both encodings are valid.
+    #
+    # Adding `pkgsHostHost.iconv` to nativeInstallCheckInputs isn't enough:
+    # the build platform's iconv(1) comes in via depsBuildBuild's
+    # `buildPackages.stdenv.cc`, which is earlier on PATH.  So prepend it.
+    export PATH="${lib.makeBinPath [ pkgsHostHost.iconv ]}:$PATH"
+  ''
+  + ''
     function disable_test {
       local test=$1 pattern=$2
       if [ $# -eq 1 ]; then
