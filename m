From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmysofa: Only run checkPhase on platforms with nodejs available
Date: Fri, 30 Oct 2026 00:50:41 +0000
Message-ID: <580756.patch.59f0e2e72037@nixpkgs.nixlore.dev>
In-Reply-To: <580756@nixpkgs.nixlore.dev>
References: <580756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580756/commits/59f0e2e720373e520458001c34d1c392cb73382a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build on powerpc64-linux.
---
 pkgs/by-name/li/libmysofa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmysofa/package.nix b/pkgs/by-name/li/libmysofa/package.nix
index dc7c0e1f9efd..4326f84d93f8 100644
--- a/pkgs/by-name/li/libmysofa/package.nix
+++ b/pkgs/by-name/li/libmysofa/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
-  doCheck = true;
+  doCheck = lib.meta.availableOn stdenv.buildPlatform nodejs;
 
   __structuredAttrs = true;
   strictDeps = true;
