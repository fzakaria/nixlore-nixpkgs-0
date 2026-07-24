From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] git: account for Unicode-normalizing ZFS check trees
Date: Fri, 24 Jul 2026 02:02:42 +0000
Message-ID: <545092.patch.150b1447a1af@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/150b1447a1afd147670560f56655057f78b5491b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gate normalization-sensitive cases on observed Unicode filename behavior while retaining other ZFS coverage.

Assisted-by: Codex
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gi/git/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 3b1d0f57ad8e..b562adb1d1d9 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -586,6 +586,16 @@ stdenv.mkDerivation (finalAttrs: {
     # Fails reproducibly on ZFS on Linux with formD normalization
     disable_test t0021-conversion
     disable_test t3910-mac-os-precompose
+    if [[ $(stat -f -c %T .) == zfs ]]; then
+      # ZFS normalization can make expected failures pass. Gate the affected
+      # cases on observed normalization, retaining other ZFS coverage.
+      substituteInPlace t/t0050-filesystem.sh \
+        --replace-fail 'test_unicode=test_expect_failure' \
+          'test_unicode="test_expect_success !UTF8_NFD_TO_NFC"'
+      substituteInPlace t/t7527-builtin-fsmonitor.sh \
+        --replace-fail "test_expect_success !UNICODE_COMPOSITION_SENSITIVE 'Unicode nfc/nfd'" \
+          "test_expect_success !UNICODE_COMPOSITION_SENSITIVE,!UTF8_NFD_TO_NFC 'Unicode nfc/nfd'"
+    fi
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # XXX: Some tests added in 2.24.0 fail.
