From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] taskflow: use C++20 standard
Date: Sun, 23 Nov 2025 20:27:12 +0000
Message-ID: <464370.patch.411a74e021f1@nixpkgs.nixlore.dev>
In-Reply-To: <464370@nixpkgs.nixlore.dev>
References: <464370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464370/commits/411a74e021f1ffae91f211eb6edba16ac7165b6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although Taskflow supports primarily C++17, you can enable C++20
> compilation through -std=c++20 to achieve better performance due to
> new C++20 features. That being said, we are actively working on
> migrating Taskflow to C++20, which is planned for the next major
> release v4.
---
 pkgs/by-name/ta/taskflow/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ta/taskflow/package.nix b/pkgs/by-name/ta/taskflow/package.nix
index 293529da8fb9..cfe18e3c20a6 100644
--- a/pkgs/by-name/ta/taskflow/package.nix
+++ b/pkgs/by-name/ta/taskflow/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    # FIXME remove once Taskflow is updated to 4.0.0
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "20")
     # building the tests implies running them in the buildPhase
     (lib.cmakeBool "TF_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
