From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glee: fix cmake 4 compatibility
Date: Sat, 11 Oct 2025 16:55:32 +0000
Message-ID: <451055.patch.9ad3a11c6b05@nixpkgs.nixlore.dev>
In-Reply-To: <451055@nixpkgs.nixlore.dev>
References: <451055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451055/commits/9ad3a11c6b05a749c3a17b33178ac7197ec5ff48
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glee/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gl/glee/package.nix b/pkgs/by-name/gl/glee/package.nix
index 184d793042bf..47da794093ac 100644
--- a/pkgs/by-name/gl/glee/package.nix
+++ b/pkgs/by-name/gl/glee/package.nix
@@ -27,6 +27,12 @@ stdenv.mkDerivation rec {
     xorg.libX11
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.8)' \
+      'cmake_minimum_required(VERSION 3.10)'
+  '';
+
   configureScript = ''
     cmake
   '';
