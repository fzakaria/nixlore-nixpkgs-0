From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.yaramod: fix build with cmake 4
Date: Fri, 28 Nov 2025 04:41:54 +0000
Message-ID: <465826.patch.15be66c9fba7@nixpkgs.nixlore.dev>
In-Reply-To: <465826@nixpkgs.nixlore.dev>
References: <465826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465826/commits/15be66c9fba7baf92a71c288f764ad2c5a9e516d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da9058f2a377193367a7cd5030b4e26a691f6668)
---
 pkgs/development/python-modules/yaramod/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/yaramod/default.nix b/pkgs/development/python-modules/yaramod/default.nix
index 7049bf0e6a23..e94ce5996dae 100644
--- a/pkgs/development/python-modules/yaramod/default.nix
+++ b/pkgs/development/python-modules/yaramod/default.nix
@@ -37,6 +37,9 @@ buildPythonPackage rec {
     cp -r --no-preserve=all ${nlohmann_json.src}/single_include/nlohmann/json.hpp deps/json/
     cp -r --no-preserve=all ${pybind11.src} deps/pybind11/
     cp -r --no-preserve=all ${gtest.src} deps/googletest/
+
+    substituteInPlace deps/pog/deps/fmt/fmt/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   dontUseCmakeConfigure = true;
