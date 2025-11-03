From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boltztrap2: fix build
Date: Mon, 03 Nov 2025 04:51:37 +0000
Message-ID: <457984.patch.2752e97f4cbe@nixpkgs.nixlore.dev>
In-Reply-To: <457984@nixpkgs.nixlore.dev>
References: <457984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457984/commits/2752e97f4cbe92873de6722ee6f70eff5c0e7653
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boltztrap2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
index 6ce0e46680ee..791596ce4a34 100644
--- a/pkgs/development/python-modules/boltztrap2/default.nix
+++ b/pkgs/development/python-modules/boltztrap2/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    substituteInPlace external/spglib-1.9.9/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.4)" "cmake_minimum_required(VERSION 3.10)"
     substituteInPlace pyproject.toml \
       --replace-fail "numpy>=2.0.0" "numpy"
   '';
