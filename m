From: "Jonas Gloning" <34194370+jonasgloning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2: use Nixpkgs jemalloc to fix reproducibility
Date: Tue, 03 Nov 2026 10:33:23 +0000
Message-ID: <582630.patch.48a3a20a8073@nixpkgs.nixlore.dev>
In-Reply-To: <582630@nixpkgs.nixlore.dev>
References: <582630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582630/commits/48a3a20a80732fe1a66f4b46c2d28cbda95c01e1
X-GitHub-Login: jonasgloning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `rust-jemalloc-sys` to link Nixpkgs' shared jemalloc instead of building
n2's vendored copy which has a CPU dependent build script.
---
 pkgs/by-name/n2/n2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/n2/n2/package.nix b/pkgs/by-name/n2/n2/package.nix
index cd15532ae21a..9323186c3dff 100644
--- a/pkgs/by-name/n2/n2/package.nix
+++ b/pkgs/by-name/n2/n2/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage {
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-LTgAaTQXW0XEbe+WS47pqSb+eU7FqjdTSO2++C3J5aM=";
 
+  buildInputs = [ rust-jemalloc-sys ];
+
   meta = {
     homepage = "https://github.com/evmar/n2";
     description = "Ninja compatible build system";
