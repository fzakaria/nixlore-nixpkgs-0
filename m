From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] zenoh-c: 1.10.0 -> 1.10.1
Date: Wed, 07 Oct 2026 14:45:14 +0000
Message-ID: <571348.patch.c2d527dd748b@nixpkgs.nixlore.dev>
In-Reply-To: <571348@nixpkgs.nixlore.dev>
References: <571348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571348/commits/c2d527dd748bb5e4b4319b95d13abeb9f18350fc
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-c/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
index 9c1acd9c654e..bd57f21441c4 100644
--- a/pkgs/by-name/ze/zenoh-c/package.nix
+++ b/pkgs/by-name/ze/zenoh-c/package.nix
@@ -10,18 +10,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenoh-c";
-  version = "1.10.0"; # nixpkgs-update: no auto update
+  version = "1.10.1"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-c";
     tag = finalAttrs.version;
-    hash = "sha256-p16dbXgPcRcvu+N7OLSVWqFI8JfCWvzLA1iovWqEVSE=";
+    hash = "sha256-d6M0mFgFhjMBwSdqqsPxZ22SKA29sghcc1tbD2CJvV0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-6eDQBXTdA4CwWT3IKFq2RvOfOt3rq4RZrqn0Q6FWRgc=";
+    hash = "sha256-5VILqwKgQVKcQxILPFNGUWDLH5ryYeUz886JVxrUlV4=";
   };
 
   outputs = [
@@ -47,8 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # ref. https://github.com/eclipse-zenoh/zenoh-c/pull/1314
   postInstall = ''
-    substituteInPlace $out/lib/pkgconfig/zenohc.pc \
-      --replace-fail "\''${prefix}/" ""
     substituteInPlace $out/lib/cmake/zenohc/zenohcConfig.cmake \
       --replace-fail "''${PACKAGE_PREFIX_DIR}" "$out"
   '';
