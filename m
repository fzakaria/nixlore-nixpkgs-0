From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.base64: init at 0.1.1
Date: Fri, 06 Nov 2026 12:55:13 +0000
Message-ID: <584002.patch.5406e3b4f49d@nixpkgs.nixlore.dev>
In-Reply-To: <584002@nixpkgs.nixlore.dev>
References: <584002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584002/commits/5406e3b4f49d1be515fe38edc0f29b414d8ac664
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/base64/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 pkgs/top-level/rocq-packages.nix              |  1 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/base64/default.nix

diff --git a/pkgs/development/rocq-modules/base64/default.nix b/pkgs/development/rocq-modules/base64/default.nix
new file mode 100644
index 000000000000..28a43ea30593
--- /dev/null
+++ b/pkgs/development/rocq-modules/base64/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  mkRocqDerivation,
+  metarocq-utils,
+  stdlib,
+  rocq-core,
+  version ? null,
+}:
+
+mkRocqDerivation {
+  pname = "base64";
+  owner = "womeier";
+  repo = "rocq-base64";
+
+  inherit version;
+  defaultVersion =
+    let
+      case = rocq: mr: out: {
+        cases = [
+          rocq
+          mr
+        ];
+        inherit out;
+      };
+    in
+    with lib.versions;
+    lib.switch
+      [
+        rocq-core.rocq-version
+        metarocq-utils.version
+      ]
+      [
+        (case (range "9.0" "9.3") (isGe "1.4") "0.1.1")
+      ]
+      null;
+
+  release."0.1.1".hash = "sha256-fx2XjmZVXSBAREHBBiFHaKSl89/24a8vG4eEMiQu6g8=";
+  releaseRev = v: "v${v}";
+
+  propagatedBuildInputs = [
+    stdlib
+    metarocq-utils
+    rocq-core.ocamlPackages.findlib
+  ];
+
+  meta = {
+    description = "Verified base64 encoding and decoding in Rocq";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ womeier ];
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index d647b6416b89..536b1ebdc107 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -76,6 +76,7 @@ let
       atbr = callPackage ../development/rocq-modules/atbr { };
       autosubst = callPackage ../development/rocq-modules/autosubst { };
       autosubst-ocaml = callPackage ../development/rocq-modules/autosubst-ocaml { };
+      base64 = callPackage ../development/rocq-modules/base64 { };
       bbv = callPackage ../development/rocq-modules/bbv { };
       bignums = callPackage ../development/rocq-modules/bignums { };
       CakeMLExtraction = callPackage ../development/rocq-modules/CakeMLExtraction { };
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 420e0d827d51..39f4aacf636b 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -75,6 +75,7 @@ let
       atbr = callPackage ../development/rocq-modules/atbr { };
       autosubst = callPackage ../development/rocq-modules/autosubst { };
       autosubst-ocaml = callPackage ../development/rocq-modules/autosubst-ocaml { };
+      base64 = callPackage ../development/rocq-modules/base64 { };
       bbv = callPackage ../development/rocq-modules/bbv { };
       bignums = callPackage ../development/rocq-modules/bignums { };
       CakeMLExtraction = callPackage ../development/rocq-modules/CakeMLExtraction { };
