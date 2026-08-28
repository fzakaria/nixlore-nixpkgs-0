From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] windows: build the threading libraries with `gccNGPackages` where that set is in use
Date: Fri, 28 Aug 2026 03:01:42 +0000
Message-ID: <557234.patch.f33fe1c5643d@nixpkgs.nixlore.dev>
In-Reply-To: <557234@nixpkgs.nixlore.dev>
References: <557234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557234/commits/f33fe1c5643d4f5e4e9a138c231a7e613b937aed
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`crossThreadsStdenv` is the libc-less compiler that `mcfgthreads` and
`winpthreads` are built with, so that a libgcc which uses their threads can be
built afterwards. The split set has that rung as a package of its own —
`gccWithLibcAndBasicLibgcc`, the real libc with only the bootstrap
single-threaded libgcc — so use it rather than the monolithic compiler on
platforms that have opted into `useGccNG`.

No effect elsewhere: nothing sets `useGccNG` on Windows yet.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/os-specific/windows/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
index 086f05147f0d..e125fae8a02a 100644
--- a/pkgs/os-specific/windows/default.nix
+++ b/pkgs/os-specific/windows/default.nix
@@ -30,6 +30,8 @@ makeScopeWithSplicing' {
       crossThreadsStdenv = overrideCC stdenvNoLibc (
         if stdenv.hostPlatform.useLLVM or false then
           buildPackages.llvmPackages.clangNoLibcxx
+        else if stdenv.hostPlatform.useGccNG or false then
+          buildPackages.gccNGPackages.gccWithLibcAndBasicLibgcc
         else
           buildPackages.gccWithoutTargetLibc.override (old: {
             bintools = old.bintools.override {
