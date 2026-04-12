From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] drbd: use finalAttrs
Date: Sun, 12 Apr 2026 19:54:41 +0000
Message-ID: <509355.patch.4a94259658a1@nixpkgs.nixlore.dev>
In-Reply-To: <509355@nixpkgs.nixlore.dev>
References: <509355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509355/commits/4a94259658a18abc31f6e44db9f388fc1c9cc895
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/drbd/utils.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/drbd/utils.nix b/pkgs/os-specific/linux/drbd/utils.nix
index e547c659afb8..623ffe0fa5f8 100644
--- a/pkgs/os-specific/linux/drbd/utils.nix
+++ b/pkgs/os-specific/linux/drbd/utils.nix
@@ -25,12 +25,12 @@
   ocf-resource-agents,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "drbd";
   version = "9.33.0";
 
   src = fetchurl {
-    url = "https://pkg.linbit.com/downloads/drbd/utils/${pname}-utils-${version}.tar.gz";
+    url = "https://pkg.linbit.com/downloads/drbd/utils/drbd-utils-${finalAttrs.version}.tar.gz";
     hash = "sha256-Ij/gfQtkbpkbM7qepBRo+aZvkDVi59p2bdD8a06jPbk=";
   };
 
@@ -133,4 +133,4 @@ stdenv.mkDerivation rec {
       mirroring the content of block devices (hard disks, partitions, logical volumes etc.) between hosts.
     '';
   };
-}
+})
