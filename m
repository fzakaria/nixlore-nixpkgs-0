From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitsandbytes: respect cudaCapabilities
Date: Mon, 05 Oct 2026 03:26:27 +0000
Message-ID: <570362.patch.7de95b23f9d4@nixpkgs.nixlore.dev>
In-Reply-To: <570362@nixpkgs.nixlore.dev>
References: <570362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570362/commits/7de95b23f9d40fb170e08dffae93b4fd125b0f4c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/bitsandbytes/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index cdfe52f85815..d12daced7169 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -159,6 +159,9 @@ buildPythonPackage (finalAttrs: {
         "cpu"
     ))
   ]
+  ++ lib.optionals cudaSupport [
+    (lib.cmakeFeature "COMPUTE_CAPABILITY" cudaPackages.flags.cmakeCudaArchitecturesString)
+  ]
   ++ lib.optionals rocmSupport [
     # ends up using g++ to build some files it shouldn't
     (lib.cmakeFeature "CMAKE_C_COMPILER" "amdclang")
