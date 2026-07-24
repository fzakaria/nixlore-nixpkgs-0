From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] curl-impersonate: set __structuredAttrs and separateDebugInfo
Date: Fri, 24 Jul 2026 22:53:34 +0000
Message-ID: <545422.patch.64e4b57c617d@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422/commits/64e4b57c617d0bbdd4a10aaa79a1756bf88cf239
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curl-impersonate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
index 9b6bb058c3cd..fc69e9222bd6 100644
--- a/pkgs/by-name/cu/curl-impersonate/package.nix
+++ b/pkgs/by-name/cu/curl-impersonate/package.nix
@@ -45,7 +45,9 @@ stdenv.mkDerivation rec {
   # warnings on `boringssl`.
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
+  separateDebugInfo = true;
   strictDeps = true;
+  __structuredAttrs = true;
 
   depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     buildPackages.stdenv.cc
