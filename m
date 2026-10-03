From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: fix tests with static stdenv
Date: Sat, 03 Oct 2026 02:08:27 +0000
Message-ID: <569641.patch.22f2a74fa297@nixpkgs.nixlore.dev>
In-Reply-To: <569641@nixpkgs.nixlore.dev>
References: <569641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569641/commits/22f2a74fa29719abfd70a32e2ece6370d9de67b5
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static stdenv exports NIX_CFLAGS_LINK=-static, while patchelf's test
suite builds shared libraries for mutation tests. Clear the linker flags
for checkPhase so these test fixtures can be linked without changing the
static patchelf executable.

Assisted-by: TraeCode (GPT-5)
---
 pkgs/development/tools/misc/patchelf/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 5cf6d8bc502f..d262dfc18b39 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -27,6 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
   # fails 8 out of 24 tests, problems when loading libc.so.6
   doCheck = stdenv.name == "stdenv-linux";
 
+  # The test suite builds shared libraries for patchelf to modify.
+  preCheck =
+    if stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+      ''
+        unset NIX_CFLAGS_LINK
+      ''
+    else
+      null;
+
   __structuredAttrs = true;
 
   meta = {
