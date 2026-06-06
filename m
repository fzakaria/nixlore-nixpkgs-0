From: "RMT" <iamrmttt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satty: 0.20.1 -> 0.21.1
Date: Sat, 06 Jun 2026 03:51:44 +0000
Message-ID: <528651.patch.c6124f5ab1c1@nixpkgs.nixlore.dev>
In-Reply-To: <528651@nixpkgs.nixlore.dev>
References: <528651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528651/commits/c6124f5ab1c10d00c7dda53abb057c635bedb6bf
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satty/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
index dd3ca2c0e3e8..0862e4efc40f 100644
--- a/pkgs/by-name/sa/satty/package.nix
+++ b/pkgs/by-name/sa/satty/package.nix
@@ -17,16 +17,19 @@
 rustPlatform.buildRustPackage (finalAttrs: {
 
   pname = "satty";
-  version = "0.20.1";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "gabm";
     repo = "Satty";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pR3Mc5Eue4YcIMcrzkyDhZPpovRFa8TW1PjL/ysH/7s=";
+    hash = "sha256-pD91+MbieZ5/YoUR0lcKnJ9bA1fn7I97NbnIwm/kL7E=";
   };
 
-  cargoHash = "sha256-/WewpLpBmD4XnjwY7NmzbglYGNKmgMLjg1pvUdqEIwo=";
+  cargoHash = "sha256-Oavfb2Jp9WO0eaT5TqRwSxU3+rm9lBxwuWTWnc2CnZ0=";
+
+  # Generate shell completions and man file
+  buildFeatures = [ "ci-release" ];
 
   nativeBuildInputs = [
     copyDesktopItems
