From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glog: Enable generation of pkg-config .pc file so dependents can find it
Date: Sun, 05 Jul 2026 20:25:55 +0000
Message-ID: <538775.patch.c9bccd97ca86@nixpkgs.nixlore.dev>
In-Reply-To: <538775@nixpkgs.nixlore.dev>
References: <538775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538775/commits/c9bccd97ca86a84cb4cce385a85e0141fa2dff9f
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glog 0.7.0 changed the default to off:
https://github.com/google/glog/commit/e1f424a7e29c5ca493cfa07a59c4ca859b680f14
---
 pkgs/by-name/gl/glog/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gl/glog/package.nix b/pkgs/by-name/gl/glog/package.nix
index cfe37529d3b3..ef5fb3be4277 100644
--- a/pkgs/by-name/gl/glog/package.nix
+++ b/pkgs/by-name/gl/glog/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     # consumers of the CMake config file to fail at the configuration step.
     # Explicitly disabling unwind support sidesteps the issue.
     "-DWITH_UNWIND=OFF"
+    # Enable pkg-config support so that a `.pc` file is generated.
+    "-DWITH_PKGCONFIG=ON"
   ];
 
   doCheck = true;
