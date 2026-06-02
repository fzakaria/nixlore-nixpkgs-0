From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drbd: 9.2.16 -> 9.3.2
Date: Tue, 02 Jun 2026 17:32:47 +0000
Message-ID: <527222.patch.a00eacba2278@nixpkgs.nixlore.dev>
In-Reply-To: <527222@nixpkgs.nixlore.dev>
References: <527222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527222/commits/a00eacba227891cc15aa873e29865bb2716f73a1
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.8
---
 pkgs/by-name/dr/drbd/driver.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drbd/driver.nix b/pkgs/by-name/dr/drbd/driver.nix
index 612dfc0c4fa2..e070dc184290 100644
--- a/pkgs/by-name/dr/drbd/driver.nix
+++ b/pkgs/by-name/dr/drbd/driver.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drbd";
-  version = "9.2.16";
+  version = "9.3.2";
 
   src = fetchurl {
     url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2ff9XtSlUnJG5y6qrRYGTgQiZdEnzywKaKR96ItF8Zw=";
+    hash = "sha256-WtV2NNS2wRjpIICrW2bgGWnrslHZygFWLSNZi/OxZv4=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -56,6 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
       DRBD is a software-based, shared-nothing, replicated storage solution
       mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
     '';
-    broken = kernel.kernelOlder "5.11";
+    broken = kernel.kernelOlder "6.19" && kernel.kernelAtLeast "6.18";
   };
 })
