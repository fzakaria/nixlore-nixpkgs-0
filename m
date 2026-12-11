From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-compute-runtime: don't link with ld.gold
Date: Fri, 11 Dec 2026 01:18:57 +0000
Message-ID: <600578.patch.2dbbdf5b630f@nixpkgs.nixlore.dev>
In-Reply-To: <600578@nixpkgs.nixlore.dev>
References: <600578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600578/commits/2dbbdf5b630fef98911e8de573b9fca7436bcf05
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU gold is deprecated, but if it's found the intel-compute-runtime
build will use it by default. Disable that logic.
---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index 6f4e1f691451..12a8f2ea9c8e 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "NEO_DISABLE_MITIGATIONS" true)
     # install ocloc without a version suffix
     (lib.cmakeBool "NEO_BUILD_UNVERSIONED_OCLOC" true)
+    # Don't try to use GNU gold
+    (lib.cmakeBool "NEO_DISABLE_LD_GOLD" true)
   ];
 
   # causes redefinition of _FORTIFY_SOURCE
