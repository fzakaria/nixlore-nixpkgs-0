From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.vst-ora: init at 1.2.1
Date: Mon, 26 Oct 2026 18:30:41 +0000
Message-ID: <579337.patch.d1cb059056ed@nixpkgs.nixlore.dev>
In-Reply-To: <579337@nixpkgs.nixlore.dev>
References: <579337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579337/commits/d1cb059056ed7ff9d1f05ef2ba03fbf2fd5ba3a8
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/vst-ora/default.nix          | 34 +++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |  1 +
 pkgs/top-level/rocq-packages.nix              |  1 +
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/vst-ora/default.nix

diff --git a/pkgs/development/rocq-modules/vst-ora/default.nix b/pkgs/development/rocq-modules/vst-ora/default.nix
new file mode 100644
index 000000000000..f46cc79935d9
--- /dev/null
+++ b/pkgs/development/rocq-modules/vst-ora/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  mkRocqDerivation,
+  iris,
+  version ? null,
+}:
+
+mkRocqDerivation {
+  pname = "vst-ora";
+  owner = "mansky1";
+  repo = "ora";
+  inherit version;
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+    with lib.versions;
+    lib.switch iris.version [
+      (case (isEq "4.5.0") "1.2.1")
+    ] null;
+  release."1.2.1".hash = "sha256-o6+BnqYe3JA0VVWRNw9yhYKsoPm1Xjjx71pNdLQ1U6M=";
+  releaseRev = v: "v${v}";
+
+  propagatedBuildInputs = [ iris ];
+
+  meta = {
+    description = "Ordered Resource Algebras for Iris, as used by VST";
+    longDescription = ''
+      The Ordered Resource Algebra (ORA) logic is a variant of the Iris base logic that allows use of both linear and affine resources.
+    '';
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ remix7531 ];
+  };
+}
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index d0e9e2f4db52..d647b6416b89 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -286,6 +286,7 @@ let
           };
         })
       );
+      vst-ora = callPackage ../development/rocq-modules/vst-ora { };
       wasmcert = callPackage ../development/rocq-modules/wasmcert { };
       waterproof = callPackage ../development/rocq-modules/waterproof { };
       zorns-lemma = callPackage ../development/rocq-modules/zorns-lemma { };
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 77b5ee3354f1..420e0d827d51 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -284,6 +284,7 @@ let
           };
         })
       );
+      vst-ora = callPackage ../development/rocq-modules/vst-ora { };
       wasmcert = callPackage ../development/rocq-modules/wasmcert { };
       waterproof = callPackage ../development/rocq-modules/waterproof { };
       zorns-lemma = callPackage ../development/rocq-modules/zorns-lemma { };
