From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.frama-c-metacsl: init at 0.11
Date: Thu, 12 Nov 2026 16:16:05 +0000
Message-ID: <587258.patch.272f949c8b39@nixpkgs.nixlore.dev>
In-Reply-To: <587258@nixpkgs.nixlore.dev>
References: <587258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587258/commits/272f949c8b39b6ec312e87d4236848c1406b233f
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/frama-c-metacsl/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/frama-c-metacsl/default.nix

diff --git a/pkgs/development/ocaml-modules/frama-c-metacsl/default.nix b/pkgs/development/ocaml-modules/frama-c-metacsl/default.nix
new file mode 100644
index 000000000000..6c9e38e6675f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/frama-c-metacsl/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildDunePackage,
+  dune-site,
+  fetchFromGitLab,
+  frama-c,
+  withDeduce ? true,
+  swi-prolog,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "frama-c-metacsl";
+  version = "0.11";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "git.frama-c.com";
+    owner = "pub";
+    repo = "meta";
+    rev = finalAttrs.version;
+    hash = "sha256-jMvuBCXZMj2eA+ZQhRJgLMjGD7AXMMEvJU7FsOMfGMk=";
+  };
+
+  propagatedBuildInputs = [
+    dune-site
+    frama-c
+  ]
+  ++ lib.optional withDeduce swi-prolog;
+
+  postPatch =
+    if withDeduce then
+      ''
+        patchShebangs --host deduce/run.pl
+      ''
+    else
+      ''
+        sed -i 's/(deduce[^)]*)//' dune
+      '';
+
+  meta = {
+    description = "Frama-C plugin for verification of high-level ACSL requirements";
+    homepage = "https://frama-c.com/fc-plugins/metacsl.html";
+    license =
+      with lib.licenses;
+      if withDeduce then
+        AND [
+          lgpl21Only
+          gpl3Only
+        ]
+      else
+        lgpl21Only;
+    maintainers = with lib.maintainers; [ luc65r ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 726ed5d703be..fb8752013955 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -731,6 +731,8 @@ let
           why3 = pkgs.why3.override { ocamlPackages = self; };
         };
 
+        frama-c-metacsl = callPackage ../development/ocaml-modules/frama-c-metacsl { };
+
         frei0r = callPackage ../development/ocaml-modules/frei0r {
           inherit (pkgs) frei0r;
         };
