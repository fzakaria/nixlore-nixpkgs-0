From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/40] qemu: enable parallel building
Date: Sun, 23 Aug 2026 13:17:02 +0000
Message-ID: <555741.patch.f2cf00ca59f4@nixpkgs.nixlore.dev>
In-Reply-To: <555741@nixpkgs.nixlore.dev>
References: <555741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555741/commits/f2cf00ca59f4155069348c8a8a848cf9974007f7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 3e9186206e, the build, check and install phases were switched from
Ninja to Make, but stdenv only passes `-j` when `enableParallelBuilding`
is set. Due to this, QEMU's Makefile fell back to `-j1` for its Ninja
invocation, leading to very slow, serial builds.

This commit just sets `enableParallelBuilding` to true.
---
 pkgs/by-name/qe/qemu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 7eb7facb578e..28399b8031c6 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -257,6 +257,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontUseNinjaCheck = true;
   dontUseNinjaInstall = true;
   dontAddStaticConfigureFlags = true;
+  enableParallelBuilding = true;
 
   outputs = [ "out" ] ++ lib.optional enableDocs "doc" ++ lib.optional guestAgentSupport "ga";
   separateDebugInfo = true;
