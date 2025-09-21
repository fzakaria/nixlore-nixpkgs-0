From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] brunsli: fix build with cmake v4
Date: Sun, 21 Sep 2025 05:32:33 +0000
Message-ID: <444862.patch.965f006e7823@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/965f006e78235a57ac928c74412ed07442d84f0c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brunsli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/br/brunsli/package.nix b/pkgs/by-name/br/brunsli/package.nix
index c687020c0a31..1a0399733fb8 100644
--- a/pkgs/by-name/br/brunsli/package.nix
+++ b/pkgs/by-name/br/brunsli/package.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation rec {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     rm -r build
+  ''
+  # fix build with cmake v4, should be removed in next release
+  + ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'cmake_minimum_required(VERSION 3.1)' 'cmake_minimum_required(VERSION 3.10)'
   '';
 
   nativeBuildInputs = [
