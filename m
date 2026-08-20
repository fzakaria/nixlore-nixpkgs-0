From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl-impersonate: fix cross compilation
Date: Thu, 20 Aug 2026 22:22:59 +0000
Message-ID: <554837.patch.2fda09649f06@nixpkgs.nixlore.dev>
In-Reply-To: <554837@nixpkgs.nixlore.dev>
References: <554837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554837/commits/2fda09649f06f680627da65ccad1113e7fb65bfc
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsCross.aarch64-multiplatform.curl-impersonate`.

their build script parses `-target $VALUE` out of the `ZIG_FLAGS`
environment variable and passes that on to `libidn2/configure --host=$VALUE`.
---
 pkgs/by-name/cu/curl-impersonate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
index 6b3bdb4631a7..c3702686fa9a 100644
--- a/pkgs/by-name/cu/curl-impersonate/package.nix
+++ b/pkgs/by-name/cu/curl-impersonate/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     # Prebuild libidn2 (statically, with bundled libunistring) offline,
     # matching `make prepare-libidn2`.
-    BUILD_DIR="$PWD/build" ./scripts/build-libidn2.sh
+    BUILD_DIR="$PWD/build" ZIG_FLAGS='-target ${stdenv.hostPlatform.config}' ./scripts/build-libidn2.sh
   '';
 
   installPhase = ''
