From: =?utf-8?q?Emilio_L=C3=B3pez?= <emilio.lopez@trailofbits.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libff: update cmake version
Date: Tue, 23 Sep 2025 23:33:25 +0000
Message-ID: <445662.patch.2a7b8c3b5d55@nixpkgs.nixlore.dev>
In-Reply-To: <445662@nixpkgs.nixlore.dev>
References: <445662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445662/commits/2a7b8c3b5d55f936f5cb91b7ce72a14ccf67326e
X-GitHub-Login: elopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libff/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libff/package.nix b/pkgs/by-name/li/libff/package.nix
index da6ee91db807..6aee73ce3b69 100644
--- a/pkgs/by-name/li/libff/package.nix
+++ b/pkgs/by-name/li/libff/package.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation rec {
     "-DUSE_ASM=OFF"
   ];
 
-  postPatch = lib.optionalString (!enableStatic) ''
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace "VERSION 2.8" "VERSION 3.10"
+  ''
+  + lib.optionalString (!enableStatic) ''
     substituteInPlace libff/CMakeLists.txt --replace "STATIC" "SHARED"
   '';
 
