From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpid-cpp: fix build with cmake4
Date: Sat, 25 Oct 2025 12:58:23 +0000
Message-ID: <455534.patch.71bac67d54fb@nixpkgs.nixlore.dev>
In-Reply-To: <455534@nixpkgs.nixlore.dev>
References: <455534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455534/commits/71bac67d54fb5760b26e89127bb45082ce4b3203
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpid-cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/qp/qpid-cpp/package.nix b/pkgs/by-name/qp/qpid-cpp/package.nix
index 61f415e6480b..53e52140f2ae 100644
--- a/pkgs/by-name/qp/qpid-cpp/package.nix
+++ b/pkgs/by-name/qp/qpid-cpp/package.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation rec {
     sed -i '/managementgen/d' CMakeLists.txt
     sed -i '/ENV/d' src/CMakeLists.txt
     sed -i '/management/d' CMakeLists.txt
+
+    substituteInPlace {./,examples/}CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.7 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_policy(SET CMP0022 OLD)" ""
   '';
 
   env.NIX_CFLAGS_COMPILE = toString (
