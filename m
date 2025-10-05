From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsupermesh: doCheck on aarch64-darwin
Date: Sun, 05 Oct 2025 20:37:47 +0000
Message-ID: <448950.patch.2ad41ac69503@nixpkgs.nixlore.dev>
In-Reply-To: <448950@nixpkgs.nixlore.dev>
References: <448950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448950/commits/2ad41ac6950324b6b374e531a71f0503ee5abe81
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsupermesh/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/li/libsupermesh/package.nix b/pkgs/by-name/li/libsupermesh/package.nix
index 3608367671c8..4d5a41ca2e7e 100644
--- a/pkgs/by-name/li/libsupermesh/package.nix
+++ b/pkgs/by-name/li/libsupermesh/package.nix
@@ -51,12 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ mpiCheckPhaseHook ];
 
-  # On aarch64-darwin platform, the test program segfault at the line
-  # https://github.com/firedrakeproject/libsupermesh/blob/09af7c9a3beefc715fbdc23e46fdc96da8169ff6/src/tests/test_parallel_p1_inner_product_2d.F90#L164
-  # in defining the lambda subroutine pack_data_b with variable field_b.
-  # This error is test source and compiler related and does not indicate broken functionality of libsupermesh.
-  doCheck = !(stdenv.hostPlatform.system == "aarch64-darwin");
-
   passthru = {
     tests = {
       pkg-config = testers.hasPkgConfigModules {
