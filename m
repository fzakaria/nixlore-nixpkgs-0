From: "Ian Kilgore" <iank@iank.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquid-dsp: 1.8.0 -> 1.8.2
Date: Sun, 09 Aug 2026 04:15:59 +0000
Message-ID: <550693.patch.03fa17641574@nixpkgs.nixlore.dev>
In-Reply-To: <550693@nixpkgs.nixlore.dev>
References: <550693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550693/commits/03fa17641574811579ea2dc1c004804d2adc85be
X-GitHub-Login: iank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquid-dsp/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liquid-dsp/package.nix b/pkgs/by-name/li/liquid-dsp/package.nix
index 55e7f60d85df..b46e55e5ff2c 100644
--- a/pkgs/by-name/li/liquid-dsp/package.nix
+++ b/pkgs/by-name/li/liquid-dsp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "liquid-dsp";
-  version = "1.8.0";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "jgaeddert";
     repo = "liquid-dsp";
     rev = "v${version}";
-    sha256 = "sha256-IvWtoXuuIvpJfY4cyRUsPHgax2/aytYShSdxEStiPYI=";
+    sha256 = "sha256-WI0GLU/m3PVm1VjOTyPuKcopauiqdSullDyux9WUyKc=";
   };
 
   patches = [
@@ -39,6 +39,9 @@ stdenv.mkDerivation rec {
     # Prevent native cpu arch from leaking into binaries.
     (lib.cmakeBool "ENABLE_SIMD" false)
     (lib.cmakeBool "FIND_SIMD" false)
+    # Some build info is included as of 1.8.1. Most of these are not a problem
+    # or handled by the build sandbox but the hostname should be stripped.
+    (lib.cmakeBool "ENABLE_TIMESTAMPS" false)
   ];
 
   doCheck = true;
