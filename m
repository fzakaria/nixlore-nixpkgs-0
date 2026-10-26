From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet: remove vendored brotli source
Date: Mon, 26 Oct 2026 14:30:57 +0000
Message-ID: <579247.patch.ca20ab46f0cc@nixpkgs.nixlore.dev>
In-Reply-To: <579247@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247/commits/ca20ab46f0cc808523a6f556e02060ee332c0e94
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build now stops with an error when a version does not use
CLR_CMAKE_USE_SYSTEM_BROTLI, and it cannot compile the bundled copy.

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/development/compilers/dotnet/source/vmr.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index 4d860017c284..dba8d711c404 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -236,7 +236,11 @@ stdenv.mkDerivation {
   ''
   # use brotli from nixpkgs instead of the bundled copy (see also buildFlags)
   + lib.optionalString hasRuntime (
-    lib.optionalString (lib.versionOlder version "9") ''
+    ''
+      # make sure that the build cannot use the bundled copy
+      rm -r src/runtime/src/native/external/brotli
+    ''
+    + lib.optionalString (lib.versionOlder version "9") ''
       substituteInPlace \
         src/runtime/eng/SourceBuild.props \
         --replace-fail \
