From: "joncorv" <joncorv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypaper: added socat runtime dependency
Date: Mon, 17 Nov 2025 19:40:37 +0000
Message-ID: <462672.patch.643a0e977e38@nixpkgs.nixlore.dev>
In-Reply-To: <462672@nixpkgs.nixlore.dev>
References: <462672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462672/commits/643a0e977e3840f8e473487ca43b8f28d5221262
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index 1e8eb98a3d1c..0881776892d6 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -5,6 +5,7 @@
   gobject-introspection,
   wrapGAppsHook3,
   killall,
+  socat,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -35,7 +36,10 @@ python3Packages.buildPythonApplication rec {
     screeninfo
   ];
 
-  propagatedBuildInputs = [ killall ];
+  propagatedBuildInputs = [
+    killall
+    socat
+  ];
 
   # has no tests
   doCheck = false;
