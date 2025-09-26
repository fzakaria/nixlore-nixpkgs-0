From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] octopus: split outputs
Date: Fri, 26 Sep 2025 20:45:01 +0000
Message-ID: <446446.patch.dfc4f5553509@nixpkgs.nixlore.dev>
In-Reply-To: <446446@nixpkgs.nixlore.dev>
References: <446446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446446/commits/dfc4f5553509e7380d6b60939e65662fa6dc71f6
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octopus/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/oc/octopus/package.nix b/pkgs/by-name/oc/octopus/package.nix
index 787f8702ebb3..ebd65f82b5ba 100644
--- a/pkgs/by-name/oc/octopus/package.nix
+++ b/pkgs/by-name/oc/octopus/package.nix
@@ -40,6 +40,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-L97igB+bdZ19zpbffHi8DVSJXKtUyDqauUB+l5zzFwQ=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+    "testsuite"
+  ];
+
   nativeBuildInputs = [
     which
     perl
@@ -73,6 +79,7 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "OCTOPUS_MPI" enableMpi)
     (lib.cmakeBool "OCTOPUS_ScaLAPACK" enableMpi)
     (lib.cmakeBool "OCTOPUS_OpenMP" true)
+    (lib.cmakeBool "OCTOPUS_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
   nativeCheckInputs = lib.optional.enableMpi mpi;
