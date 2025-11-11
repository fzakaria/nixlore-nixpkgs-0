From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] gcadapter-oc-kmod: modernize
Date: Tue, 11 Nov 2025 20:10:07 +0000
Message-ID: <460756.patch.e6245d66ce46@nixpkgs.nixlore.dev>
In-Reply-To: <460756@nixpkgs.nixlore.dev>
References: <460756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460756/commits/e6245d66ce464f521c12ca075b23bc0940d914d5
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix b/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
index 3db979bee6d9..e269916674d3 100644
--- a/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
+++ b/pkgs/os-specific/linux/gcadapter-oc-kmod/default.nix
@@ -4,19 +4,18 @@
   fetchFromGitHub,
   kernel,
   kernelModuleMakeFlags,
-  kmod,
 }:
 
 let
   kerneldir = "lib/modules/${kernel.modDirVersion}";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gcadapter-oc-kmod";
   version = "unstable-2021-12-11";
 
   src = fetchFromGitHub {
     owner = "HannesMann";
-    repo = pname;
+    repo = "gcadapter-oc-kmod";
     rev = "d4ddf15deb74c51dbdfc814d481ef127c371f444";
     sha256 = "sha256-bHA1611rcO8/d48b1CHsiurEt3/n+5WErtHXAU7Eh1o=";
   };
