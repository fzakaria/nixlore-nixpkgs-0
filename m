From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.frama-c-luncov: init at 0.2.4
Date: Wed, 17 Dec 2025 10:31:29 +0000
Message-ID: <471623.patch.347535418066@nixpkgs.nixlore.dev>
In-Reply-To: <471623@nixpkgs.nixlore.dev>
References: <471623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471623/commits/34753541806660435922b5f7fe2273ec59c55b73
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/frama-c-luncov/default.nix  | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/frama-c-luncov/default.nix

diff --git a/pkgs/development/ocaml-modules/frama-c-luncov/default.nix b/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
new file mode 100644
index 000000000000..16ccfc348e7d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildDunePackage,
+  dune-site,
+  fetchzip,
+  frama-c,
+  menhir,
+  unionFind,
+  why3,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "frama-c-luncov";
+  version = "0.2.4";
+
+  src = fetchzip {
+    url = "https://git.frama-c.com/pub/ltest/luncov/-/archive/${finalAttrs.version}/luncov-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-E7zzm9qs34V+sRHElpe1JKHjeyXGALXVj1DNMVzlWn0=";
+  };
+
+  nativeBuildInputs = [
+    menhir
+  ];
+
+  propagatedBuildInputs = [
+    dune-site
+    frama-c
+    unionFind
+    why3
+  ];
+
+  meta = {
+    description = "Luncov plugin of Frama-C, part of the LTest suite";
+    homepage = "https://frama-c.com/fc-plugins/ltest.html";
+    license = lib.licenses.lgpl2;
+    maintainers = with lib.maintainers; [ redianthus ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 86c74750aacc..8b6ba6746045 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -653,6 +653,8 @@ let
 
         frama-c-lannotate = callPackage ../development/ocaml-modules/frama-c-lannotate { };
 
+        frama-c-luncov = callPackage ../development/ocaml-modules/frama-c-luncov { };
+
         frei0r = callPackage ../development/ocaml-modules/frei0r {
           inherit (pkgs) frei0r;
         };
