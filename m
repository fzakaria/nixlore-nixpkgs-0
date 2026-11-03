From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tsid: fix clang openmp
Date: Tue, 03 Nov 2026 17:58:48 +0000
Message-ID: <582768.patch.1c4acff9a5e3@nixpkgs.nixlore.dev>
In-Reply-To: <582768@nixpkgs.nixlore.dev>
References: <582768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582768/commits/1c4acff9a5e30299828c24efcbfb6356e54929b8
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsid/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ts/tsid/package.nix b/pkgs/by-name/ts/tsid/package.nix
index e233d491fb77..0f2be1591577 100644
--- a/pkgs/by-name/ts/tsid/package.nix
+++ b/pkgs/by-name/ts/tsid/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   jrl-cmakemodules,
   lib,
+  llvmPackages,
   osqp-eigen,
   pinocchio,
   proxsuite,
@@ -36,7 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     jrl-cmakemodules
-  ];
+  ]
+  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   propagatedBuildInputs = [
     eiquadprog
