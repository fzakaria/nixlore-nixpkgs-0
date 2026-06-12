From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.aeneas: init at 2026.06.12
Date: Fri, 12 Jun 2026 09:46:24 +0000
Message-ID: <530999.patch.ce4a299968e0@nixpkgs.nixlore.dev>
In-Reply-To: <530999@nixpkgs.nixlore.dev>
References: <530999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530999/commits/ce4a299968e0e3586ddcd36fac626b8464e3a2bd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/aeneas/default.nix          | 58 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/aeneas/default.nix

diff --git a/pkgs/development/ocaml-modules/aeneas/default.nix b/pkgs/development/ocaml-modules/aeneas/default.nix
new file mode 100644
index 000000000000..ea17be64e274
--- /dev/null
+++ b/pkgs/development/ocaml-modules/aeneas/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+
+  # propagatedBuildInputs,
+  charon,
+  core_unix,
+  domainslib,
+  ocamlgraph,
+  progress,
+  visitors,
+
+  nix-update-script,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "aeneas";
+  version = "2026.06.12";
+  __structuredAttrs = true;
+
+  minimalOCamlVersion = "5.1";
+
+  src = fetchFromGitHub {
+    owner = "AeneasVerif";
+    repo = "aeneas";
+    tag = "nightly-${finalAttrs.version}";
+    hash = "sha256-loTnCy4lNJki+dSShZ35jKyOWIh1XcPwN7oY7CyFa04=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  propagatedBuildInputs = [
+    charon
+    core_unix
+    domainslib
+    ocamlgraph
+    progress
+    visitors
+  ];
+
+  # The test suite consists of heavy integration tests that require the full
+  # toolchain (Rust, charon and the F*/Coq/Lean backends), so it is not run here.
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=unstable" ];
+  };
+
+  meta = {
+    description = "Verification toolchain for Rust programs";
+    homepage = "https://github.com/AeneasVerif/aeneas";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "aeneas";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5d4f8316a419..8913bb36c421 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -22,6 +22,8 @@ let
 
         afl-persistent = callPackage ../development/ocaml-modules/afl-persistent { };
 
+        aeneas = callPackage ../development/ocaml-modules/aeneas { };
+
         alcotest = callPackage ../development/ocaml-modules/alcotest { };
 
         alcotest-lwt = callPackage ../development/ocaml-modules/alcotest/lwt.nix { };
