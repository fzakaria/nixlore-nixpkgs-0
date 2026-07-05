From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mdfried: move env variables into env for structuredAttrs
Date: Sun, 05 Jul 2026 10:07:10 +0000
Message-ID: <538634.patch.ca8f22ec09bc@nixpkgs.nixlore.dev>
In-Reply-To: <538634@nixpkgs.nixlore.dev>
References: <538634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538634/commits/ca8f22ec09bca3f7c692e8c93b23a6cacebaf715
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New instances of environment variables outside of env should not be introduced.

(cherry picked from commit 4af074100f497298d819887b22a1b4efead158f3)
---
 pkgs/by-name/md/mdfried/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdfried/package.nix b/pkgs/by-name/md/mdfried/package.nix
index c6ff3e1ca665..52eac913a73a 100644
--- a/pkgs/by-name/md/mdfried/package.nix
+++ b/pkgs/by-name/md/mdfried/package.nix
@@ -59,8 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libiconv
   ];
 
-  CFLAGS_aarch64_apple_darwin = lib.optionalString stdenv.hostPlatform.isDarwin "-UTARGET_OS_MAC";
-  CXXFLAGS_aarch64_apple_darwin = lib.optionalString stdenv.hostPlatform.isDarwin "-UTARGET_OS_MAC";
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    CFLAGS_aarch64_apple_darwin = "-UTARGET_OS_MAC";
+    CXXFLAGS_aarch64_apple_darwin = "-UTARGET_OS_MAC";
+  };
 
   doCheck = true;
 
