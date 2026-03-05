From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.yajl-tcl: fix for GCC 15
Date: Thu, 05 Mar 2026 13:16:41 +0000
Message-ID: <496886.patch.009bccbfbf97@nixpkgs.nixlore.dev>
In-Reply-To: <496886@nixpkgs.nixlore.dev>
References: <496886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496886/commits/009bccbfbf97ed3090b6ed29679e69fb2e15dcd2
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 15 issue: https://github.com/NixOS/nixpkgs/issues/475479
Upstream issue: https://github.com/flightaware/yajl-tcl/pull/45
---
 pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
index 8230d16119d3..9b5f71c9cc97 100644
--- a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
@@ -29,6 +29,11 @@ mkTclDerivation rec {
     yajl
   ];
 
+  buildFlags = [
+    # https://github.com/flightaware/yajl-tcl/pull/45
+    "CFLAGS=-std=gnu17"
+  ];
+
   meta = {
     description = "Tcl bindings for Yet Another JSON Library";
     homepage = "https://github.com/flightaware/yajl-tcl";
