From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.casatools: fix build
Date: Mon, 16 Nov 2026 19:35:15 +0000
Message-ID: <589139.patch.c2d27cdeb6a0@nixpkgs.nixlore.dev>
In-Reply-To: <589139@nixpkgs.nixlore.dev>
References: <589139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589139/commits/c2d27cdeb6a0f1420e536c1d2e975023c2a0c831
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/casatools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/casatools/default.nix b/pkgs/development/python-modules/casatools/default.nix
index 868891e5dc4a..80c57bf530b6 100644
--- a/pkgs/development/python-modules/casatools/default.nix
+++ b/pkgs/development/python-modules/casatools/default.nix
@@ -79,6 +79,11 @@ buildPythonPackage (finalAttrs: {
     cp ${finalAttrs.xml_jar} scripts/java/${finalAttrs.jarName}
     echo "${finalAttrs.version} ${finalAttrs.version}" > version.txt
     sed -i 's/def compute_version():/def compute_version():\n    return "${finalAttrs.version}"\ndef _compute_version_orig():/' setup.py
+
+    substituteInPlace src/code/CMakeLists.txt src/tools/CMakeLists.txt \
+      --replace-fail 'set(CMAKE_CXX_STANDARD 17)' 'set(CMAKE_CXX_STANDARD 20)' \
+      --replace-fail 'set(CMAKE_CXX_FLAGS "''${CMAKE_CXX_FLAGS} -std=c++17")' \
+                     'set(CMAKE_CXX_FLAGS "''${CMAKE_CXX_FLAGS} -std=c++20")'
   '';
 
   # Tests require a full CASA data directory and network access
