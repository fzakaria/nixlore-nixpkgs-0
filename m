From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdpgw: 2.2.0 -> 3.0.0
Date: Sun, 15 Nov 2026 01:20:08 +0000
Message-ID: <588417.patch.2472f8f39e8a@nixpkgs.nixlore.dev>
In-Reply-To: <588417@nixpkgs.nixlore.dev>
References: <588417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588417/commits/2472f8f39e8ac1d6b3638787ff9e5c4e1d838b5a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bolkedebruin/rdpgw/releases/tag/v3.0.0
---
 pkgs/by-name/rd/rdpgw/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/rd/rdpgw/package.nix b/pkgs/by-name/rd/rdpgw/package.nix
index c235f884e233..9bcb4fe58378 100644
--- a/pkgs/by-name/rd/rdpgw/package.nix
+++ b/pkgs/by-name/rd/rdpgw/package.nix
@@ -8,27 +8,22 @@
 
 buildGoModule (finalAttrs: {
   pname = "rdpgw";
-  version = "2.2.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "bolkedebruin";
     repo = "rdpgw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V0TmRo0MBYrpyn7kmazU93prMOvkkI5/x15P7gV88lA=";
+    hash = "sha256-shOv/fJrFGQspK2kyO5yX483trnSjwMjsd0UE6glYAI=";
   };
 
-  patches = [ ./go-sum.patch ];
-
-  vendorHash = "sha256-KH3c8IAFkXCDLleRTiTnXx+q6LpLl6oTswwmLZPUUSI=";
+  vendorHash = "sha256-i2CsuC0X9qoQCwNyvKhiVbbRQ2GCJwpDfVfN7HI4U0A=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ pam ];
 
-  ldflags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   meta = {
     description = "Remote Desktop Gateway";
