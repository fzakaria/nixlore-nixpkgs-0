From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boehmgc: use structured attrs
Date: Thu, 11 Sep 2025 16:58:21 +0000
Message-ID: <442097.patch.f281275faa02@nixpkgs.nixlore.dev>
In-Reply-To: <442097@nixpkgs.nixlore.dev>
References: <442097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442097/commits/f281275faa029d300032fc169d91d60f5ca9865a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This resolves the issue reported in https://github.com/NixOS/nixpkgs/pull/439943#discussion_r2333175238
---
 pkgs/by-name/bo/boehmgc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
index 5755e462fad4..901d77097875 100644
--- a/pkgs/by-name/bo/boehmgc/package.nix
+++ b/pkgs/by-name/bo/boehmgc/package.nix
@@ -22,6 +22,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "boehm-gc";
   version = "8.2.8";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bdwgc";
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
     "doc"
   ];
+
   separateDebugInfo = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.libc != "musl";
 
   nativeBuildInputs = [
