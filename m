From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grap: fix build with cmake4
Date: Wed, 31 Dec 2025 16:24:16 +0000
Message-ID: <475658.patch.4faa7d6993c0@nixpkgs.nixlore.dev>
In-Reply-To: <475658@nixpkgs.nixlore.dev>
References: <475658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475658/commits/4faa7d6993c0ba27877aecbde75db5b8ecbfcab6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grap/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grap/package.nix b/pkgs/by-name/gr/grap/package.nix
index b51ce8452a0c..3115c362ac7f 100644
--- a/pkgs/by-name/gr/grap/package.nix
+++ b/pkgs/by-name/gr/grap/package.nix
@@ -50,6 +50,9 @@ python3Packages.buildPythonApplication rec {
   ];
 
   postPatch = ''
+    substituteInPlace src/CMakeLists.txt \
+     --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+
     substituteInPlace src/tools/grap-match/CMakeLists.txt --replace-fail "/usr/local/bin" "$out/bin"
 
     substituteInPlace src/tools/grap/CMakeLists.txt --replace-fail "/usr/local/bin" "$out/bin"
@@ -61,7 +64,7 @@ python3Packages.buildPythonApplication rec {
 
   postInstall = ''
     cd $out/${python3Packages.python.sitePackages}
-    mv pygrap.so _pygrap.so
+
     substituteInPlace pygrap.py \
       --replace-fail "import imp" "import importlib" \
       --replace-fail "imp." "importlib."
