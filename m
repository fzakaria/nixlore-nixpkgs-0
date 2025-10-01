From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromium: remove redundant `run_mksnapshot_default` build target
Date: Wed, 01 Oct 2025 18:24:32 +0000
Message-ID: <447800.patch.f88bb1c2680d@nixpkgs.nixlore.dev>
In-Reply-To: <447800@nixpkgs.nixlore.dev>
References: <447800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447800/commits/f88bb1c2680d06ef2137a7835af313e594cc0a5f
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build target, mksnapshot, was added all the way back in 2014 in
8d54dc6d13ac3b42e45d95a2cfb971e7c01ad39c to add support for grsecurity.

A few years later in 2017, grsecurity made their free testing patches
private, forcing nixpkgs to drop the grsecurity-flavored linux
kernel in 32b8512e54b864ecf8c2b1e115c1a3f18e90a8c3.

Roughtly another year later, 1b146a8c6f55b23981c3817d8346f95bb3a799fe
removed paxutils from the stdenv and the remaining paxmark invocations
in various build expressions. The explicit mksnapshot build target,
however, remained, for no reason.

In 2023, 0a05fbb9a010337454b942011bfa92168b2efc17 renamed the target
from mksnapshot to run_mksnapshot_default for cross-compilation reasons.

Note that removing it does not improve compile times in any meaningful
way. This is because mksnapshot is implicitly pulled in by the main
build target, chrome. It does, however, make the ninja task count
more accurate and build dependency errors that would previously only
happen in chrome but not mksnapshot, no longer require to first build
mksnapshot and instead fail immediately.

(cherry picked from commit 658df016886973832d928b9e3a78227025ba595d)
---
 pkgs/applications/networking/browsers/chromium/browser.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 9006e143ed6e..99d0f4bd1a68 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -10,7 +10,6 @@ mkChromiumDerivation (base: rec {
   name = "chromium-browser";
   packageName = "chromium";
   buildTargets = [
-    "run_mksnapshot_default"
     "chrome_sandbox"
     "chrome"
   ];
