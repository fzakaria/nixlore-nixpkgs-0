From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] io: fix build for cmake4
Date: Sat, 29 Nov 2025 18:32:19 +0000
Message-ID: <466335.patch.4862d4947ec0@nixpkgs.nixlore.dev>
In-Reply-To: <466335@nixpkgs.nixlore.dev>
References: <466335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466335/commits/4862d4947ec02a334c0e71153dcf022e6bc0250d
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
