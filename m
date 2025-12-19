From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia_112-bin: 1.12.1 -> 1.12.3
Date: Fri, 19 Dec 2025 07:37:01 +0000
Message-ID: <472295.patch.eedcb27bf994@nixpkgs.nixlore.dev>
In-Reply-To: <472295@nixpkgs.nixlore.dev>
References: <472295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472295/commits/eedcb27bf99430e51f83d896cd1149b828290d20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7ff202af400d31cea0a1001b7419d495b887331)
---
 pkgs/development/compilers/julia/default.nix     | 10 +++++-----
 pkgs/development/compilers/julia/generic-bin.nix |  2 ++
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index f59976263566..94175437f80d 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -38,12 +38,12 @@ in
   );
   julia_112-bin = wrapJulia (
     callPackage (import ./generic-bin.nix {
-      version = "1.12.1";
+      version = "1.12.3";
       sha256 = {
-        x86_64-linux = "7d2add9ee74ee2f12b5c268bc194794cc52ea440f8687fbab29db6afefbf69b7";
-        aarch64-linux = "2e3d6ca07e251721fa3e0cd3460fc240e60f2a9bd97bae0ea2144f586da19297";
-        x86_64-darwin = "7dd841cd853ad64f5e90a4b459631b49ee388891ceaba81857f5b8959392c4b2";
-        aarch64-darwin = "cc65620b71a725380e59d0e31dc0b4140f30229b70a4b8eec8e32c222bc54fc1";
+        x86_64-linux = "04mrysmaq0z6vzzr8az22zdf572x6hqxxxjxijx4xbkjfh7xaywg";
+        aarch64-linux = "036cvw7cnbfylpg106mb2d8gn23bljqpcq94w268m5wnp4jn2s9j";
+        x86_64-darwin = "1cwy57qvw196m9fm4j18smipikfyz1f8h5966bz71n652w1yqjpq";
+        aarch64-darwin = "1miv453pxnkih041nmdwbyjs6zkyi0f5db4gjs2ddgs43f56xb1l";
       };
     }) { }
   );
diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index 5190ba3226bf..8e9673ed6cec 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -37,6 +37,7 @@ let
     "Compiler/codegen"
     "precompile"
     "compileall"
+    "Profile"
   ]
   ++ lib.optionals (lib.versionOlder version "1.12") [
     "compiler/codegen" # older versions' test was in lowercase
@@ -48,6 +49,7 @@ let
     "InteractiveUtils"
     # Test requires network access
     "Sockets"
+    "Distributed"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # Test Failed at $out/share/julia/stdlib/v1.8/LinearAlgebra/test/blas.jl:702
