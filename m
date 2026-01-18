From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.dtschema: 2025.08 -> 2025.12
Date: Sun, 18 Jan 2026 04:10:40 +0000
Message-ID: <481221.patch.71bdc1e89402@nixpkgs.nixlore.dev>
In-Reply-To: <481221@nixpkgs.nixlore.dev>
References: <481221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481221/commits/71bdc1e8940231a61d35f75ab7bfb5e6bf21e4f7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dtschema/default.nix            | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index eddcadc8dd56..56b28a5ac4f4 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "dtschema";
-  version = "2025.08";
+  version = "2025.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devicetree-org";
     repo = "dt-schema";
     tag = "v${version}";
-    sha256 = "sha256-SW2WAVB7ZSgKRjIyFdMqe8tRIuM97ZVBg4d0BJC6SBI=";
+    sha256 = "sha256-DCkZDI0/W/4IkMzaa769vKJxlSMWoEsLIdlyChYd+Mk=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
@@ -46,13 +46,7 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [ sorki ];
 
-    broken = (
-      # Library not loaded: @rpath/libfdt.1.dylib
-      stdenv.hostPlatform.isDarwin
-      ||
-
-        # see https://github.com/devicetree-org/dt-schema/issues/108
-        lib.versionAtLeast jsonschema.version "4.18"
-    );
+    # Library not loaded: @rpath/libfdt.1.dylib
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
