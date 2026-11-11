From: =?utf-8?q?Carlos_Tom=C3=A9_Corti=C3=B1as?= <carlos.tome.cortinas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agda: Add standard-library-meta
Date: Wed, 11 Nov 2026 13:26:09 +0000
Message-ID: <586719.patch.a7c5ae7a3941@nixpkgs.nixlore.dev>
In-Reply-To: <586719@nixpkgs.nixlore.dev>
References: <586719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586719/commits/a7c5ae7a39413b8f03845bfc8ca9967b063ecdba
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../agda/standard-library-meta/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/agda-packages.nix              |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/libraries/agda/standard-library-meta/default.nix

diff --git a/pkgs/development/libraries/agda/standard-library-meta/default.nix b/pkgs/development/libraries/agda/standard-library-meta/default.nix
new file mode 100644
index 000000000000..54e33d33477b
--- /dev/null
+++ b/pkgs/development/libraries/agda/standard-library-meta/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  mkDerivation,
+  fetchFromGitHub,
+  standard-library,
+  standard-library-classes,
+}:
+
+mkDerivation rec {
+  pname = "standard-library-meta";
+  version = "2.4";
+
+  libraryFile = "agda-stdlib-meta.agda-lib";
+
+  src = fetchFromGitHub {
+    repo = "agda-stdlib-meta";
+    owner = "agda";
+    rev = "v${version}";
+    hash = "sha256-glzhBrOMHHxHrulNyW+5Tnz4MJNkYjvTJhGF/XYoTR8=";
+  };
+
+  buildInputs = [
+    standard-library
+    standard-library-classes
+  ];
+
+  meta = {
+    homepage = "https://github.com/agda/agda-stdlib-meta";
+    description = "Meta-programming utilities for Agda";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      carlostome
+    ];
+  };
+}
diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index c7d7b0bbf72f..5f41f37d8c32 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -39,6 +39,8 @@ let
 
       standard-library-classes = callPackage ../development/libraries/agda/standard-library-classes { };
 
+      standard-library-meta = callPackage ../development/libraries/agda/standard-library-meta { };
+
       iowa-stdlib = callPackage ../development/libraries/agda/iowa-stdlib { };
 
       agda-prelude = callPackage ../development/libraries/agda/agda-prelude { };
