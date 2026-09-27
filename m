From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darwin.libcxx: 21.1.6+apple-sdk-26.5 -> 22.1.6+apple-sdk-27.0
Date: Sun, 27 Sep 2026 11:01:58 +0000
Message-ID: <567433.patch.68d4b6e89aba@nixpkgs.nixlore.dev>
In-Reply-To: <567433@nixpkgs.nixlore.dev>
References: <567433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567433/commits/68d4b6e89aba0003bea53c81dd20f07a5c85c0e1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://releases.llvm.org/22.1.0/projects/libcxx/docs/ReleaseNotes.html
---
 pkgs/os-specific/darwin/by-name/li/libcxx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix b/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix
index fce5590a1821..1d31f4d2bca2 100644
--- a/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libcxx/package.nix
@@ -1,7 +1,7 @@
 {
-  # Use the text-based stubs and headers from the latest SDK (currently 15.x). This is safe because
+  # Use the text-based stubs and headers from the latest SDK. This is safe because
   # using features that are not available on an older deployment target is a hard error.
-  apple-sdk_26,
+  apple-sdk_27,
   stdenvNoCC,
 }:
 
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "libcxx";
   # Keep this in sync with the corresponding LLVM libc++ version
   # defined as `_LIBCPP_VERSION` in `usr/include/c++/v1/__config`.
-  version = "21.1.6+apple-sdk-${apple-sdk_26.version}";
-  inherit (apple-sdk_26) src;
+  version = "22.1.6+apple-sdk-${apple-sdk_27.version}";
+  inherit (apple-sdk_27) src;
 
   dontConfigure = true;
   dontBuild = true;
