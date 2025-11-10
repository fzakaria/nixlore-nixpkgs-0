From: "Sascha Grunert" <sgrunert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] runc: 1.1.15 -> 1.3.0
Date: Mon, 10 Nov 2025 11:43:49 +0000
Message-ID: <460325.patch.fe2b82e2441d@nixpkgs.nixlore.dev>
In-Reply-To: <460325@nixpkgs.nixlore.dev>
References: <460325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460325/commits/fe2b82e2441df82cb66891194f164ad0c9093170
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sascha Grunert <sgrunert@redhat.com>
(cherry picked from commit 473f4fef08a9543c39ec2f5041df45bd531d772e)
---
 pkgs/by-name/ru/runc/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/runc/package.nix b/pkgs/by-name/ru/runc/package.nix
index e478f91e80c4..f5986ade70e6 100644
--- a/pkgs/by-name/ru/runc/package.nix
+++ b/pkgs/by-name/ru/runc/package.nix
@@ -9,19 +9,20 @@
   libapparmor,
   libseccomp,
   libselinux,
+  runtimeShell,
   makeWrapper,
   nixosTests,
 }:
 
 buildGoModule rec {
   pname = "runc";
-  version = "1.1.15";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "opencontainers";
     repo = "runc";
-    rev = "v${version}";
-    hash = "sha256-y8TcMyNRkVfmNkumhohBoyiU6GM8/yLXT/CTFPmXlU4=";
+    tag = "v${version}";
+    hash = "sha256-oXoDio3l23Z6UyAhb9oDMo1O4TLBbFyLh9sRWXnfLVY=";
   };
 
   vendorHash = null;
@@ -44,7 +45,10 @@ buildGoModule rec {
     libapparmor
   ];
 
-  makeFlags = [ "BUILDTAGS+=seccomp" ];
+  makeFlags = [
+    "BUILDTAGS+=seccomp"
+    "SHELL=${runtimeShell}"
+  ];
 
   buildPhase = ''
     runHook preBuild
