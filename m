From: "Wolfgang Meier" <55190123+womeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.read-file: init at 0.0.3
Date: Thu, 03 Dec 2026 10:46:23 +0000
Message-ID: <597023.patch.d0aaab7b3cd5@nixpkgs.nixlore.dev>
In-Reply-To: <597023@nixpkgs.nixlore.dev>
References: <597023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597023/commits/d0aaab7b3cd5bf9c7e9a96f7b36201482f62e6bb
X-GitHub-Login: womeier-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/read-file/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/read-file/default.nix

diff --git a/pkgs/development/rocq-modules/read-file/default.nix b/pkgs/development/rocq-modules/read-file/default.nix
new file mode 100644
index 000000000000..d50701dbd8bb
--- /dev/null
+++ b/pkgs/development/rocq-modules/read-file/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  mkRocqDerivation,
+  rocq-core,
+  stdlib,
+  version ? null,
+}:
+
+mkRocqDerivation {
+  pname = "read-file";
+  owner = "theorem-labs";
+  repo = "rocq-read-file";
+  inherit version;
+
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+    lib.switch rocq-core.rocq-version [
+      (case (lib.versions.range "9.0" "9.3") "0.0.3")
+    ] null;
+  release."0.0.3".hash = "sha256-H2a5VRzcLCijUnSXMLSnGpD0HtvMxvWzWJyVmSnFg0E=";
+  releaseRev = v: "v${v}";
+
+  useDune = true;
+  nativeBuildInputs = [ rocq-core.ocamlPackages.ppx_optcomp ];
+  propagatedBuildInputs = [ stdlib ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    dune runtest -p rocq-read-file
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Read binary files into Rocq primitive values";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ womeier ];
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index a906cdcca2ce..4c9ad3cefe4b 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -212,6 +212,7 @@ let
       parseque = callPackage ../development/rocq-modules/parseque { };
       pocklington = callPackage ../development/rocq-modules/pocklington { };
       QuickChick = callPackage ../development/rocq-modules/QuickChick { };
+      read-file = callPackage ../development/rocq-modules/read-file { };
       reglang = callPackage ../development/rocq-modules/reglang { };
       relation-algebra = callPackage ../development/rocq-modules/relation-algebra { };
       rewriter = callPackage ../development/rocq-modules/rewriter { };
