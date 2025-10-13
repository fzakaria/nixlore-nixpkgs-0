From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ocamlPackages.opam-client: init at 2.4.1
Date: Mon, 13 Oct 2025 09:08:49 +0000
Message-ID: <451607.patch.127aa79cac9a@nixpkgs.nixlore.dev>
In-Reply-To: <451607@nixpkgs.nixlore.dev>
References: <451607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451607/commits/127aa79cac9aea7bbe82c8139431a8b9acaa8d9e
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/opam-client/default.nix     | 33 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/opam-client/default.nix

diff --git a/pkgs/development/ocaml-modules/opam-client/default.nix b/pkgs/development/ocaml-modules/opam-client/default.nix
new file mode 100644
index 000000000000..9840c87c2894
--- /dev/null
+++ b/pkgs/development/ocaml-modules/opam-client/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildDunePackage,
+  base64,
+  cmdliner,
+  opam,
+  opam-repository,
+  opam-solver,
+  opam-state,
+  re,
+}:
+
+buildDunePackage {
+  pname = "opam-client";
+
+  inherit (opam) src version;
+
+  configureFlags = [ "--disable-checks" ];
+
+  propagatedBuildInputs = [
+    base64
+    cmdliner
+    opam-repository
+    opam-solver
+    opam-state
+    re
+  ];
+
+  meta = opam.meta // {
+    description = "Actions on the opam root, switches, installations, and front-end";
+    maintainers = with lib.maintainers; [ stepbrobd ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 37c82b78f2fc..ca85774f0051 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1580,6 +1580,8 @@ let
           inherit (pkgs) opam;
         };
 
+        opam-client = callPackage ../development/ocaml-modules/opam-client { };
+
         opam-file-format = callPackage ../development/ocaml-modules/opam-file-format { };
 
         opam-format = callPackage ../development/ocaml-modules/opam-format { };
