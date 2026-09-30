From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfetto: build with '-std=c++20'
Date: Wed, 30 Sep 2026 14:24:33 +0000
Message-ID: <568675.patch.ef9c4d81698c@nixpkgs.nixlore.dev>
In-Reply-To: <568675@nixpkgs.nixlore.dev>
References: <568675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568675/commits/ef9c4d81698cc8617b6f3de4f01fac2d6f97f884
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abseil-cpp is built with C++20, perfetto must use the same version.

Fixes: https://github.com/NixOS/nixpkgs/issues/568538
---
 pkgs/by-name/pe/perfetto/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
index aa82a2789216..59f26d555ebf 100644
--- a/pkgs/by-name/pe/perfetto/package.nix
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -80,6 +80,7 @@ let
   toGnFlags = lib.mapAttrsToList (name: value: "${name}=${toGnValue value}");
 
   commonGnFlags = {
+    extra_cxxflags = "-std=c++20";
     is_debug = false;
     is_system_compiler = true;
     is_clang = stdenv.cc.isClang;
