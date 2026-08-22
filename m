From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.apfs: 0.3.20 -> 0.3.21-unstable-2025-08-15
Date: Sat, 22 Aug 2026 03:35:25 +0000
Message-ID: <555282.patch.244e0ab6a7b5@nixpkgs.nixlore.dev>
In-Reply-To: <555282@nixpkgs.nixlore.dev>
References: <555282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555282/commits/244e0ab6a7b575ad63014da35b9f4157da8f6db1
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarily use the latest rev to include Kernel 7.2 fixes missing from v0.3.21
---
 pkgs/os-specific/linux/apfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/apfs/default.nix b/pkgs/os-specific/linux/apfs/default.nix
index 5aa49720489b..011a9ead164e 100644
--- a/pkgs/os-specific/linux/apfs/default.nix
+++ b/pkgs/os-specific/linux/apfs/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  tag = "0.3.20";
+  tag = "0.3.21-unstable-2025-08-15";
 in
 stdenv.mkDerivation {
   pname = "apfs";
@@ -17,8 +17,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "linux-apfs";
     repo = "linux-apfs-rw";
-    tag = "v${tag}";
-    hash = "sha256-sT84qK5rpPwxKVrtaIPpAUBvzFqNgTHaDHgKXWYCkV4=";
+    rev = "a10279ce663bdbe4d32baef83930e5ba7d69d7df";
+    hash = "sha256-4om16XuBURnOVK4SOrPu1Aj/p5F9/SA4tajo6HMDgI0=";
   };
 
   hardeningDisable = [ "pic" ];
