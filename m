From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] conglomerate: fix build with cmake4
Date: Tue, 04 Nov 2025 00:01:27 +0000
Message-ID: <458285.patch.bf654e42bb63@nixpkgs.nixlore.dev>
In-Reply-To: <458285@nixpkgs.nixlore.dev>
References: <458285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458285/commits/bf654e42bb635b6ceb605f6c9465d02aae08bf16
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conglomerate/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/conglomerate/package.nix b/pkgs/by-name/co/conglomerate/package.nix
index 5c4fc39a8ddc..a200d9fe49c9 100644
--- a/pkgs/by-name/co/conglomerate/package.nix
+++ b/pkgs/by-name/co/conglomerate/package.nix
@@ -47,6 +47,11 @@ stdenv.mkDerivation {
     "-DBICPL_DIR=${bicpl}/lib"
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   postFixup = ''
     for p in $out/bin/*; do
       wrapProgram $p --prefix PERL5LIB : $PERL5LIB --set PATH "${
