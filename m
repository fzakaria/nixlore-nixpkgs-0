From: "Mysaa Java" <mysaa@hadoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.unicoq: init at 1.6-9.1
Date: Mon, 03 Aug 2026 23:29:43 +0000
Message-ID: <548967.patch.d5ad54cd6052@nixpkgs.nixlore.dev>
In-Reply-To: <548967@nixpkgs.nixlore.dev>
References: <548967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548967/commits/d5ad54cd6052660eed79e736cb0611c991416414
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/unicoq/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/unicoq/default.nix

diff --git a/pkgs/development/rocq-modules/unicoq/default.nix b/pkgs/development/rocq-modules/unicoq/default.nix
new file mode 100644
index 000000000000..8f2a178711db
--- /dev/null
+++ b/pkgs/development/rocq-modules/unicoq/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  mkRocqDerivation,
+  rocq-core,
+  version ? null,
+}:
+
+mkRocqDerivation {
+  pname = "unicoq";
+  owner = "unicoq";
+  inherit version;
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+    with lib.versions;
+    lib.switch rocq-core.version [
+      (case (range "9.1" "9.1") "1.6-9.1")
+      (case (range "8.20" "9.0") "1.6-8.20")
+      (case (range "8.19" "8.19") "1.6-8.19")
+    ] null;
+  release."1.6-9.1".hash = "sha256-RMLXIuubfUCzww8leMF40z9I+lPpo7Y0oIeDDavpgVo=";
+  release."1.6-8.20".hash = "sha256-zne9LB0lGdqUfrBe8cDK8fwuxfBDFU4PqNlt9nl7rNI=";
+  release."1.6-8.19".hash = "sha256-fDk60B8AzJwiemxHGgWjNu6PTu6NcJoI9uK7Ww2AT14=";
+  releaseRev = v: "v${v}";
+  mlPlugin = true;
+  meta = {
+    description = "Enhanced unification algorithm for Coq";
+    license = lib.licenses.mit;
+  };
+  preBuild = ''
+    rocq makefile -f _CoqProject -o Makefile
+  '';
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index d3adb57ae40e..6860dbdd853b 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -65,6 +65,7 @@ let
       rocqnavi = callPackage ../development/rocq-modules/rocqnavi { };
       stdlib = callPackage ../development/rocq-modules/stdlib { };
       stdpp = callPackage ../development/rocq-modules/stdpp { };
+      unicoq = callPackage ../development/rocq-modules/unicoq { };
       vsrocq-language-server = callPackage ../development/rocq-modules/vsrocq-language-server { };
 
       filterPackages = doesFilter: if doesFilter then filterRocqPackages self else self;
