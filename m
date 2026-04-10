From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] darwin.libpcap: migrate to use darwin.sourceRelease
Date: Fri, 10 Apr 2026 00:12:52 +0000
Message-ID: <508474.patch.9cd197eb1daf@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474/commits/9cd197eb1dafde832d67ce62c156c7115325c00a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/li/libpcap/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix b/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix
index 2fbff68ebfbe..54e10ca22739 100644
--- a/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix
@@ -1,8 +1,8 @@
 {
   lib,
-  apple-sdk_15,
   bison,
   bluez,
+  fetchFromGitHub,
   flex,
   mkAppleDerivation,
   stdenv,
@@ -14,7 +14,13 @@
 }:
 
 let
-  xnu = apple-sdk_15.sourceRelease "xnu";
+  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
+  xnu = fetchFromGitHub {
+    owner = "apple-oss-distributions";
+    repo = "xnu";
+    rev = "xnu-11417.121.6";
+    hash = "sha256-o4tCuCAIgAYg/Li3wTs12mVWr5C/4vbwu1zi+kJ9d6w=";
+  };
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "libpcap-deps-private-headers";
