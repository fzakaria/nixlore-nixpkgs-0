From: =?utf-8?q?Carlos_Tom=C3=A9_Corti=C3=B1as?= <carlos.tome.cortinas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agda: Add standard-library-classes
Date: Wed, 11 Nov 2026 13:26:08 +0000
Message-ID: <586719.patch.d70b44301fc8@nixpkgs.nixlore.dev>
In-Reply-To: <586719@nixpkgs.nixlore.dev>
References: <586719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586719/commits/d70b44301fc89d28ec7878e6c27a26819d0de540
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../agda/standard-library-classes/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/agda-packages.nix              |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/agda/standard-library-classes/default.nix

diff --git a/pkgs/development/libraries/agda/standard-library-classes/default.nix b/pkgs/development/libraries/agda/standard-library-classes/default.nix
new file mode 100644
index 000000000000..52d343768e85
--- /dev/null
+++ b/pkgs/development/libraries/agda/standard-library-classes/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  mkDerivation,
+  fetchFromGitHub,
+  standard-library,
+}:
+
+mkDerivation rec {
+  pname = "standard-library-classes";
+  version = "2.4";
+
+  libraryFile = "agda-stdlib-classes.agda-lib";
+
+  src = fetchFromGitHub {
+    repo = "agda-stdlib-classes";
+    owner = "agda";
+    rev = "v${version}";
+    hash = "sha256-Wzeg5d527TXFgbInht4GdC2B24GLSEHuEt+23tM6dA8=";
+  };
+
+  buildInputs = [ standard-library ];
+
+  meta = {
+    homepage = "https://github.com/agda/agda-stdlib-classes";
+    description = "Type-classes for the Agda standard library";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      carlostome
+    ];
+  };
+}
diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index 3f1d33f0f459..c7d7b0bbf72f 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -37,6 +37,8 @@ let
 
       standard-library = callPackage ../development/libraries/agda/standard-library { };
 
+      standard-library-classes = callPackage ../development/libraries/agda/standard-library-classes { };
+
       iowa-stdlib = callPackage ../development/libraries/agda/iowa-stdlib { };
 
       agda-prelude = callPackage ../development/libraries/agda/agda-prelude { };
