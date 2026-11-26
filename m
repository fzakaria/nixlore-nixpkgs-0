From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pythonocc-core: fix build with swig 4.5
Date: Thu, 26 Nov 2026 20:28:39 +0000
Message-ID: <593823.patch.554f71b60316@nixpkgs.nixlore.dev>
In-Reply-To: <593823@nixpkgs.nixlore.dev>
References: <593823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593823/commits/554f71b60316a6daca302ae630d336795b8f41da
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6c28803ff0f7a79112a13455bda472f49a4dd5a)
---
 pkgs/development/python-modules/pythonocc-core/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
index 7e2b087c44e0..953aa4bb2e30 100644
--- a/pkgs/development/python-modules/pythonocc-core/default.nix
+++ b/pkgs/development/python-modules/pythonocc-core/default.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fni6crPs58e8MUr2SfVHVD5nPFIEQcOfuAMLXJlWg88=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'find_package(SWIG 4.2.1...4.4.1 REQUIRED)' 'find_package(SWIG 4.2.1...4.5.1 REQUIRED)'
+  '';
+
   nativeBuildInputs = [
     cmake
     swig
