From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] libbacktrace: retain unwinding without libc++
Date: Fri, 24 Jul 2026 02:02:35 +0000
Message-ID: <545092.patch.0e22cb629449@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/0e22cb62944970475bd060a1e7e088602d01e260
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select libunwind directly for the LLVM bootstrap configuration that has no libc++ provider.

Assisted-by: Codex
---
 pkgs/by-name/li/libbacktrace/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libbacktrace/package.nix b/pkgs/by-name/li/libbacktrace/package.nix
index 2b1fffe8e1a0..77770d0c14ee 100644
--- a/pkgs/by-name/li/libbacktrace/package.nix
+++ b/pkgs/by-name/li/libbacktrace/package.nix
@@ -28,7 +28,10 @@ let
   # derivation!
   stdenv' =
     if stdenvNoCC.hostPlatform.useLLVM or false then
-      overrideCC stdenvNoCC buildPackages.llvmPackages.clangNoLibcxx
+      # Keep stack unwinding available without introducing the C++ runtime cycle.
+      overrideCC stdenvNoCC (
+        buildPackages.llvmPackages.clangWithLibcAndBasicRtAndLibcxx.override { libcxx = null; }
+      )
     else if stdenvNoCC.hostPlatform.useGccNG or false then
       overrideCC stdenvNoCC buildPackages.gccNGPackages.gccWithLibatomic
     else
