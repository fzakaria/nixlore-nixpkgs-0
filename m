From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdl: 0.19.0 -> 0.20.2
Date: Fri, 01 May 2026 07:52:20 +0000
Message-ID: <515331.patch.6074eff3b9f3@nixpkgs.nixlore.dev>
In-Reply-To: <515331@nixpkgs.nixlore.dev>
References: <515331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515331/commits/6074eff3b9f376a93973c240a17e64a915fbe48c
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdl/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/td/tdl/package.nix b/pkgs/by-name/td/tdl/package.nix
index 94b7a1e90bdf..1d836a91f6f1 100644
--- a/pkgs/by-name/td/tdl/package.nix
+++ b/pkgs/by-name/td/tdl/package.nix
@@ -5,16 +5,22 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tdl";
-  version = "0.19.0";
+  version = "0.20.2";
 
   src = fetchFromGitHub {
     owner = "iyear";
     repo = "tdl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EYS4EK0NmNHnvjMkf5AHrYpZeGw+n2ovFDLanbqpF4Y=";
+    hash = "sha256-xDCvZ6a7xW5kJ+3nsCQGASypzrosjihI0hlSobBWwj0=";
   };
 
-  vendorHash = "sha256-GpqgH23eK0h2BYxjN5TNUWEOT72smYdUoD1Iy6L2jL4=";
+  vendorHash = "sha256-dMuDmW3WtXU1Awuw7KKSCk1o/GKpBfsrqfvb3wVNGWw=";
+
+  postPatch = ''
+    rm go.work go.work.sum
+    go mod edit -replace github.com/iyear/tdl/core=./core
+    go mod edit -replace github.com/iyear/tdl/extension=./extension
+  '';
 
   ldflags = [
     "-s"
@@ -22,6 +28,10 @@ buildGoModule (finalAttrs: {
     "-X=github.com/iyear/tdl/pkg/consts.Version=${finalAttrs.version}"
   ];
 
+  env.GOGC = "50";
+
+  buildFlags = [ "-p=1" ];
+
   # Filter out the main executable
   subPackages = [ "." ];
 
