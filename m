From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscap: drop redundant CMAKE_EXPORT_NO_PACKAGE_REGISTRY flag
Date: Sun, 17 May 2026 21:27:51 +0000
Message-ID: <521379.patch.a15deb408825@nixpkgs.nixlore.dev>
In-Reply-To: <521379@nixpkgs.nixlore.dev>
References: <521379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521379/commits/a15deb408825027f06b7f0a22b38453795b0f4e3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmake setup hook already prepends -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON
to cmakeFlags for every consumer (pkgs/by-name/cm/cmake/setup-hook.sh:93),
so setting it again here is a no-op. openscap was the only package in
pkgs/ still doing so.

Assisted-by: claude-code with Opus 4.7 xhigh
---
 pkgs/by-name/op/openscap/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index 8a72586f1dce..07c05832ccdf 100644
--- a/pkgs/by-name/op/openscap/package.nix
+++ b/pkgs/by-name/op/openscap/package.nix
@@ -135,7 +135,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DCMAKE_INSTALL_DATADIR=share"
     "-DBUILD_TESTING=ON"
-    "-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON"
     "-DCMAKE_POLICY_DEFAULT_CMP0025=NEW"
   ];
 
