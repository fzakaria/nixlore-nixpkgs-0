From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/44] darwin.libpcap: use XNU source release headers
Date: Sat, 18 Apr 2026 19:01:52 +0000
Message-ID: <511211.patch.fcafb8b98c7f@nixpkgs.nixlore.dev>
In-Reply-To: <511211@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211/commits/fcafb8b98c7f4a25c7bdf484004dbf44e8b7faaf
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/li/libpcap/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix b/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix
index 54e10ca22739..a97f166faa7b 100644
--- a/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libpcap/package.nix
@@ -2,9 +2,9 @@
   lib,
   bison,
   bluez,
-  fetchFromGitHub,
   flex,
   mkAppleDerivation,
+  sourceRelease,
   stdenv,
   stdenvNoCC,
   unifdef,
@@ -14,13 +14,7 @@
 }:
 
 let
-  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
-  xnu = fetchFromGitHub {
-    owner = "apple-oss-distributions";
-    repo = "xnu";
-    rev = "xnu-11417.121.6";
-    hash = "sha256-o4tCuCAIgAYg/Li3wTs12mVWr5C/4vbwu1zi+kJ9d6w=";
-  };
+  xnu = sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "libpcap-deps-private-headers";
