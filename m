From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-filter: fix cmake-4 build
Date: Sat, 18 Oct 2025 07:06:19 +0000
Message-ID: <453144.patch.c38a4555ae50@nixpkgs.nixlore.dev>
In-Reply-To: <453144@nixpkgs.nixlore.dev>
References: <453144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453144/commits/c38a4555ae50d6d29a3cca5f67e7e9fd28eb3b11
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* As noted in https://github.com/nixos/nixpkgs/issues/445447.
---
 pkgs/by-name/ya/yaml-filter/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yaml-filter/package.nix b/pkgs/by-name/ya/yaml-filter/package.nix
index 1f7f19b9ddef..56884cd7ec40 100644
--- a/pkgs/by-name/ya/yaml-filter/package.nix
+++ b/pkgs/by-name/ya/yaml-filter/package.nix
@@ -6,11 +6,15 @@
   libyaml,
   pkg-config,
 }:
-
 stdenv.mkDerivation rec {
   pname = "yaml-filter";
   version = "0.2.0";
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2." "cmake_minimum_required(VERSION 3.10"
+  '';
+
   src = fetchFromGitHub {
     owner = "OpenSCAP";
     repo = "yaml-filter";
