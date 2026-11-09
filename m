From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: don't set -fno-omit-frame-pointer on AVR
Date: Mon, 09 Nov 2026 15:45:52 +0000
Message-ID: <585537.patch.577c43b91b9c@nixpkgs.nixlore.dev>
In-Reply-To: <585537@nixpkgs.nixlore.dev>
References: <585537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585537/commits/577c43b91b9cd9057dfe0900f10a6bade4d2b5e2
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #399014 the wrapper forces frame pointers on every target except
x86_32 and s390. On AVR this makes functions keep the Y register pair
(one of only three pointer registers) as a frame pointer, which costs
code size on chips with a few KiB of flash and buys nothing, as there is
no unwinder or profiler on these microcontrollers. A QMK keyboard
firmware for an ATmega32u4 shrinks from 17076 to 16142 bytes without it.

Only the AVR cross toolchain is rebuilt; the wrappers for other
platforms keep the same derivations.

Fixes #585479

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/build-support/cc-wrapper/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 0dacd8b93c53..25e60ed46ef2 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -907,9 +907,13 @@ stdenvNoCC.mkDerivation {
     # performance regressions:
     #   https://bugs.launchpad.net/ubuntu-z-systems/+bug/2064538
     #   https://github.com/NixOS/nixpkgs/issues/428260
+    # Also skip AVR: with only three pointer registers and a few KiB of flash,
+    # reserving Y as a frame pointer costs code size and there is no unwinder
+    # to use it:
+    #   https://github.com/NixOS/nixpkgs/issues/585479
     + (
       let
-        enable_fp = !targetPlatform.isx86_32 && !targetPlatform.isS390;
+        enable_fp = !targetPlatform.isx86_32 && !targetPlatform.isS390 && !targetPlatform.isAvr;
         enable_leaf_fp =
           !isFlang
           && enable_fp
