From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packwiz: 0-unstable-2026-02-18 -> 0-unstable-2026-10-14
Date: Wed, 04 Nov 2026 00:24:27 +0000
Message-ID: <582918.patch.1a148468993b@nixpkgs.nixlore.dev>
In-Reply-To: <582918@nixpkgs.nixlore.dev>
References: <582918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582918/commits/1a148468993b6d68d439a3d65fe6a002d5f912e6
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (deepseek-v4.1-flash)
---
 pkgs/by-name/pa/packwiz/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/packwiz/package.nix b/pkgs/by-name/pa/packwiz/package.nix
index 70f2444ee8c2..b0ed45c41e07 100644
--- a/pkgs/by-name/pa/packwiz/package.nix
+++ b/pkgs/by-name/pa/packwiz/package.nix
@@ -4,22 +4,24 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 buildGoModule {
   pname = "packwiz";
-  version = "0-unstable-2026-02-18";
+  version = "0-unstable-2026-10-14";
 
   src = fetchFromGitHub {
     owner = "packwiz";
     repo = "packwiz";
-    rev = "dfd8b68a4796c763e25bad50265ea1f1233e24f1";
-    sha256 = "sha256-QK8sY7e6QHhg+GH8NiiePGFlsQBI0jjUlsgBuq1Yopc=";
+    rev = "170b22d785959dda5876b54b7f16e1b807a57fb6";
+    sha256 = "sha256-GGOa5GtoeFNgGzZ4lrNDIp8NHxk9P9P6bze+c2FQC8M=";
+  };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
   };
-  passthru.updateScript = unstableGitUpdater { };
 
-  vendorHash = "sha256-ChUE4hWl+UyPpbzK0GbJTD0AoBCogI7qGstga4+WujI=";
+  vendorHash = "sha256-qvRlOxxvHffnsXy4MhbGIBGCDPtok/ymS/sUAJ5sGR0=";
 
   nativeBuildInputs = [
     installShellFiles
