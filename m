From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] io: fix build for cmake4
Date: Mon, 08 Dec 2025 13:32:30 +0000
Message-ID: <468981.patch.8a4fc6988fcb@nixpkgs.nixlore.dev>
In-Reply-To: <468981@nixpkgs.nixlore.dev>
References: <468981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468981/commits/8a4fc6988fcb7e3dce37ade3a3e52eba78d8d13d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4862d4947ec02a334c0e71153dcf022e6bc0250d)
---
 pkgs/by-name/io/io/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/io/io/package.nix b/pkgs/by-name/io/io/package.nix
index b7954a8ddaa4..03f1c5ad7fe5 100644
--- a/pkgs/by-name/io/io/package.nix
+++ b/pkgs/by-name/io/io/package.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail 'cmake_minimum_required(VERSION 2.8)' 'cmake_minimum_required(VERSION 3.10)'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
