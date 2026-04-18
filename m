From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/44] darwin.network_cmds: use XNU source release headers
Date: Sat, 18 Apr 2026 19:01:54 +0000
Message-ID: <511211.patch.d62cc6db8828@nixpkgs.nixlore.dev>
In-Reply-To: <511211@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211/commits/d62cc6db8828c94d21dae7ff806c6fd06c492a28
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/ne/network_cmds/package.nix         | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
index fcc585842573..0c0f908b5af0 100644
--- a/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
@@ -1,23 +1,17 @@
 {
-  fetchFromGitHub,
   libpcap,
   libresolv,
   libutil,
   mkAppleDerivation,
   openssl,
   pkg-config,
+  sourceRelease,
   stdenvNoCC,
   unifdef,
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
     name = "network_cmds-deps-private-headers";
