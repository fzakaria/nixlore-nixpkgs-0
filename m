From: "Slendi" <slendi@socopon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shiboken2: Fix CMake build
Date: Mon, 06 Oct 2025 14:52:34 +0000
Message-ID: <449160.patch.21120692bf19@nixpkgs.nixlore.dev>
In-Reply-To: <449160@nixpkgs.nixlore.dev>
References: <449160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449160/commits/21120692bf1992569fcf4b9d4fc5b6ecc174199e
X-GitHub-Login: slendidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Slendi <slendi@socopon.com>
---
 .../development/python-modules/shiboken2/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
index f8d1eb12fb21..2721ecb36329 100644
--- a/pkgs/development/python-modules/shiboken2/default.nix
+++ b/pkgs/development/python-modules/shiboken2/default.nix
@@ -16,6 +16,18 @@ stdenv.mkDerivation {
 
   postPatch = ''
     cd sources/shiboken2
+    substituteInPlace doc/CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 3.1)" \
+      "cmake_minimum_required(VERSION 3.10)"
+    for i in {.,ApiExtractor}/CMakeLists.txt; do
+      substituteInPlace $i --replace-fail \
+        "cmake_minimum_required(VERSION 3.1)" \
+        "cmake_minimum_required(VERSION 3.10)"
+      substituteInPlace $i --replace-fail \
+        "cmake_policy(VERSION 3.1)" \
+        "cmake_policy(VERSION 3.10)"
+    done
+    head CMakeLists.txt
   '';
 
   CLANG_INSTALL_DIR = llvmPackages.libclang.out;
