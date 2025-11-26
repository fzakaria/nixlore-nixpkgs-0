From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] parmetis: fix build with cmake4
Date: Wed, 26 Nov 2025 09:02:55 +0000
Message-ID: <465189.patch.05db0fdfa8d1@nixpkgs.nixlore.dev>
In-Reply-To: <465189@nixpkgs.nixlore.dev>
References: <465189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465189/commits/05db0fdfa8d168e29489925538543819dddbd89b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b1404e5d0a82a6a3364db44132a7a373edff4f9)
---
 pkgs/by-name/pa/parmetis/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
index 370f9e217d6c..86e83b1522d4 100644
--- a/pkgs/by-name/pa/parmetis/package.nix
+++ b/pkgs/by-name/pa/parmetis/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation {
     hash = "sha256-L9SLyr7XuBUniMH3JtaBrUHIGzVTF5pr014xovQf2cI=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [ cmake ];
   enableParallelBuilding = true;
   buildInputs = [
