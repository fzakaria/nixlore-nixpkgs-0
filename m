From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.argon2-cffi-bindings: 25.1.0 -> 26.1.0
Date: Tue, 17 Nov 2026 09:42:17 +0000
Message-ID: <589427.patch.2d9699a87660@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/2d9699a876601ada62b773c22d8892382cccd372
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hynek/argon2-cffi-bindings/releases/tag/26.1.0
---
 .../argon2-cffi-bindings/default.nix               | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/argon2-cffi-bindings/default.nix b/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
index b3d802196c69..c43e58c3bc9a 100644
--- a/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
+++ b/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
@@ -4,29 +4,37 @@
   fetchFromGitHub,
   libargon2,
   cffi,
+  cmake,
+  ninja,
+  scikit-build-core,
   setuptools-scm,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "argon2-cffi-bindings";
-  version = "25.1.0";
+  version = "26.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hynek";
     repo = "argon2-cffi-bindings";
     tag = version;
-    hash = "sha256-UDPxwqEpsmByAPM7lz3cxZz8jWwCEdghPlKXt8zQrfc=";
+    hash = "sha256-1938M2ALMcAIdTYTHCmJIAW1YyJPYhewZXOyFIJg/ZY=";
   };
 
   buildInputs = [ libargon2 ];
 
   build-system = [
-    setuptools-scm
     cffi
+    cmake
+    ninja
+    setuptools-scm
+    scikit-build-core
   ];
 
+  dontUseCmakeConfigure = true;
+
   dependencies = [ cffi ];
 
   env.ARGON2_CFFI_USE_SYSTEM = 1;
