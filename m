From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.libcxx: 19.1.2+apple-sdk-15.5 -> 20.1.0+apple-sdk-26.0
Date: Sun, 14 Dec 2025 12:53:48 +0000
Message-ID: <470724.patch.176c6512ba96@nixpkgs.nixlore.dev>
In-Reply-To: <470724@nixpkgs.nixlore.dev>
References: <470724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470724/commits/176c6512ba96423c2c2ee921dbb215b17480a126
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/libcxx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/libcxx/default.nix b/pkgs/os-specific/darwin/libcxx/default.nix
index f1a0e63833b5..dd5b8694518a 100644
--- a/pkgs/os-specific/darwin/libcxx/default.nix
+++ b/pkgs/os-specific/darwin/libcxx/default.nix
@@ -1,7 +1,7 @@
 {
   # Use the text-based stubs and headers from the latest SDK (currently 15.x). This is safe because
   # using features that are not available on an older deployment target is a hard error.
-  apple-sdk_15,
+  apple-sdk_26,
   stdenvNoCC,
 }:
 
@@ -9,8 +9,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "libcxx";
   # Keep this in sync with the corresponding LLVM libc++ version
   # defined as `_LIBCPP_VERSION` in `usr/include/c++/v1/__config`.
-  version = "19.1.2+apple-sdk-${apple-sdk_15.version}";
-  inherit (apple-sdk_15) src;
+  version = "20.1.0+apple-sdk-${apple-sdk_26.version}";
+  inherit (apple-sdk_26) src;
 
   dontConfigure = true;
   dontBuild = true;
