From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] blender: remove redundant check
Date: Tue, 09 Sep 2025 16:56:04 +0000
Message-ID: <441511.patch.76b046476aed@nixpkgs.nixlore.dev>
In-Reply-To: <441511@nixpkgs.nixlore.dev>
References: <441511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441511/commits/76b046476aedcb0aa00bb3a0de18f0360bcf6ea2
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already done by addDriverRunpath.
---
 pkgs/by-name/bl/blender/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index a12fd6147e77..f80ed56cde62 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -350,7 +350,6 @@ stdenv'.mkDerivation (finalAttrs: {
   postFixup =
     lib.optionalString cudaSupport ''
       for program in $out/bin/blender $out/bin/.blender-wrapped; do
-        isELF "$program" || continue
         addDriverRunpath "$program"
       done
     ''
