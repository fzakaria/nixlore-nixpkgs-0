From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenoh-c: clean
Date: Thu, 19 Nov 2026 11:21:51 +0000
Message-ID: <590392.patch.539b04b2f71a@nixpkgs.nixlore.dev>
In-Reply-To: <590392@nixpkgs.nixlore.dev>
References: <590392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590392/commits/539b04b2f71ab1483292d89afb7adbc31b6b3342
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is released upstream
---
 pkgs/by-name/ze/zenoh-c/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
index fbd528f4251b..f3000aa8a514 100644
--- a/pkgs/by-name/ze/zenoh-c/package.nix
+++ b/pkgs/by-name/ze/zenoh-c/package.nix
@@ -45,12 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
   ];
 
-  # ref. https://github.com/eclipse-zenoh/zenoh-c/pull/1314
-  postInstall = ''
-    substituteInPlace $out/lib/cmake/zenohc/zenohcConfig.cmake \
-      --replace-fail "''${PACKAGE_PREFIX_DIR}" "$out"
-  '';
-
   strictDeps = true;
   __structuredAttrs = true;
 
