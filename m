From: =?utf-8?q?Andr=C3=A9_Schr=C3=B6der?= <andre.schroeder@andresco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.lua-resty-dns: init at 0.23
Date: Tue, 11 Nov 2025 02:00:39 +0000
Message-ID: <460542.patch.47f1480f38ea@nixpkgs.nixlore.dev>
In-Reply-To: <460542@nixpkgs.nixlore.dev>
References: <460542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460542/commits/47f1480f38ead5e45cd5bbcc68e93e196cfc7fcb
X-GitHub-Login: schra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 6ac705ba1ade..7419786842fa 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -202,6 +202,30 @@ rec {
     }
   ) { };
 
+  lua-resty-dns = callPackage (
+    { fetchFromGitHub }:
+    buildLuaPackage rec {
+      pname = "lua-resty-dns";
+      version = "0.23";
+
+      src = fetchFromGitHub {
+        owner = "openresty";
+        repo = "lua-resty-dns";
+        rev = "v${version}";
+        sha256 = "sha256-VQOVMja74kjPjhtqIAVy8S5cxdkNwTL6bmXTr/RUE/A=";
+      };
+
+      propagatedBuildInputs = [ lua-resty-lrucache ];
+
+      meta = with lib; {
+        description = "DNS resolver for the nginx lua module";
+        homepage = "https://github.com/openresty/lua-resty-dns";
+        license = licenses.bsd3;
+        maintainers = with maintainers; [ schra ];
+      };
+    }
+  ) { };
+
   luv = callPackage ../development/lua-modules/luv { };
   libluv = callPackage ../development/lua-modules/luv/lib.nix { };
 
