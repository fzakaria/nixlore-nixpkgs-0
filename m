From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/82] swiftPackages.swift-driver: drop toolchain stdlib patch
Date: Wed, 14 Oct 2026 12:57:42 +0000
Message-ID: <574002.patch.d02038430a2a@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/d02038430a2ab6a3552bb0aaa065d395991852f9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the stubs and shared libraries are in the standard location in
the toolchain, this patch is unnecessary.
---
 .../swift/by-name/sw/swift-driver/package.nix |  2 --
 ...-the-repl-find-the-stdlib-in-Nixpkgs.patch | 30 -------------------
 2 files changed, 32 deletions(-)
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-driver/patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix
index 683e923f374d..8dcaa8c0d8da 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-driver/package.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Align Swift Driver’s subcommand lookup behavior with the legacy/C++ frontend. Nixpkgs needs this because it
     # builds and installs SwiftPM separately from the rest of the Swift toolchain. Otherwise, `swift build` will fail.
     ./patches/0003-Search-PATH-for-subcommands.patch
-    # The stdlib is located at the top-level `lib` folder in the toolchain in Nixpkgs. Help `swift repl` find it there.
-    ./patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-driver/patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch b/pkgs/development/compilers/swift/by-name/sw/swift-driver/patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch
deleted file mode 100644
index eab86d85e61d..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-driver/patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Mon, 7 Sep 2026 19:24:08 -0400
-Subject: [PATCH 4/4] Help the repl find the stdlib in Nixpkgs
-
-The stdlib is located at `lib` instead of `lib/swift/<platform>`, but
-`swift repl` only searches the latter for it.
----
- Sources/SwiftDriver/Jobs/ReplJob.swift | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/Sources/SwiftDriver/Jobs/ReplJob.swift b/Sources/SwiftDriver/Jobs/ReplJob.swift
-index e7ff7999..d3f75ff2 100644
---- a/Sources/SwiftDriver/Jobs/ReplJob.swift
-+++ b/Sources/SwiftDriver/Jobs/ReplJob.swift
-@@ -25,6 +25,11 @@ extension Driver {
-     )
-     try commandLine.appendAll(.framework, .L, from: &parsedOptions)
- 
-+    // Nixpkgs puts Swift libraries in `lib` instead of `lib/swift/<platform>`. Help `swift repl` find the stdlib there.
-+    let toolchainPath = try toolchain.resolvedTool(.swiftCompiler).path.parentDirectory.parentDirectory
-+    let libPath = toolchainPath.appending(component: "lib")
-+    commandLine.append(contentsOf: [.flag("-L"), .path(.absolute(libPath))])
-+
-     // Squash important frontend options into a single argument for LLDB.
-     let lldbCommandLine: [Job.ArgTemplate] = [.squashedArgumentList(option: "--repl=", args: commandLine)]
-     return Job(
--- 
-2.54.0
-
