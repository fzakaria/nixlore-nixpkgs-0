From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ddcci-driver: 0.4.5-unstable-{2024-09-26 -> 2025-09-27}
Date: Sun, 11 Jan 2026 17:38:10 +0000
Message-ID: <479099.patch.6365d72c4104@nixpkgs.nixlore.dev>
In-Reply-To: <479099@nixpkgs.nixlore.dev>
References: <479099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479099/commits/6365d72c410411179b5e2362b9bb593ea150bda6
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ddcci/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/ddcci/default.nix b/pkgs/os-specific/linux/ddcci/default.nix
index 9e0fbb6894bd..fbef48622ac2 100644
--- a/pkgs/os-specific/linux/ddcci/default.nix
+++ b/pkgs/os-specific/linux/ddcci/default.nix
@@ -4,29 +4,20 @@
   fetchFromGitLab,
   kernel,
   kernelModuleMakeFlags,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
   pname = "ddcci-driver";
-  version = "0.4.5-unstable-2024-09-26";
+  version = "0.4.5-unstable-2025-09-27";
   name = "${pname}-${kernel.version}-${version}";
 
   src = fetchFromGitLab {
     owner = "${pname}-linux";
     repo = "${pname}-linux";
-    rev = "0233e1ee5eddb4b8a706464f3097bad5620b65f4";
-    hash = "sha256-Osvojt8UE+cenOuMoSY+T+sODTAAKkvY/XmBa5bQX88=";
+    rev = "bbb7553373f815d78e93a4a9f071ce968563694a";
+    hash = "sha256-fQjsDjbtFKhs0bUCFfKRgCg516TXdwIkhKEbIISjgs0=";
   };
 
-  patches = [
-    # See https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/merge_requests/17
-    (fetchpatch {
-      url = "https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/commit/e0605c9cdff7bf3fe9587434614473ba8b7e5f63.patch";
-      hash = "sha256-sTq03HtWQBd7Wy4o1XbdmMjXQE2dG+1jajx4HtwBHjM=";
-    })
-  ];
-
   hardeningDisable = [ "pic" ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
