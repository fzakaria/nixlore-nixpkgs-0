From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.otel: fix build with gcc 16
Date: Sat, 31 Oct 2026 19:04:11 +0000
Message-ID: <581498.patch.cfd247fa6569@nixpkgs.nixlore.dev>
In-Reply-To: <581498@nixpkgs.nixlore.dev>
References: <581498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581498/commits/cfd247fa6569b92c7597223a8b2e08f0d65bca33
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/otel/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules/otel/package.nix b/pkgs/servers/http/nginx/modules/otel/package.nix
index b57658456203..e3ad3532bd50 100644
--- a/pkgs/servers/http/nginx/modules/otel/package.nix
+++ b/pkgs/servers/http/nginx/modules/otel/package.nix
@@ -3,6 +3,7 @@
   c-ares,
   cmake,
   fetchFromGitHub,
+  fetchpatch,
   grpc,
   lib,
   mkNginxPlugin,
@@ -27,6 +28,14 @@ mkNginxPlugin (finalAttrs: {
     hash = "sha256-pGe+1nPH8zUQhcyVxH5/nxwNFMsoOYCUecuDVs1rS4o=";
   };
 
+  patches = [
+    # Fix build with GCC16 / C++20
+    (fetchpatch {
+      url = "https://github.com/nginx/nginx-otel/commit/e3b6c98b1556e4c82cec39acc7be91a62449fa84.patch";
+      hash = "sha256-wdV9gLfl6dETkVlo2pnA2v2iPG3jXHfAe2Zf47lqdoM=";
+    })
+  ];
+
   # nginx-otel can only be loaded dynamically.
   dynamic = true;
 
