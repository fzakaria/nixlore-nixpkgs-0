From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.cmon: init at 0.2
Date: Thu, 16 Jul 2026 07:52:53 +0000
Message-ID: <542499.patch.3c1e9970b90e@nixpkgs.nixlore.dev>
In-Reply-To: <542499@nixpkgs.nixlore.dev>
References: <542499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542499/commits/3c1e9970b90e041008a08f155899de6b858e6efa
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cmon/default.nix            | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cmon/default.nix

diff --git a/pkgs/development/ocaml-modules/cmon/default.nix b/pkgs/development/ocaml-modules/cmon/default.nix
new file mode 100644
index 000000000000..3edc0bb5e226
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cmon/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  grenier,
+  pprint,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "cmon";
+  version = "0.2";
+
+  src = fetchurl {
+    url = "https://github.com/let-def/cmon/releases/download/v${finalAttrs.version}/cmon-${finalAttrs.version}.tbz";
+    hash = "sha256-lJi5NV27YqyDgUx1i4vBj/buzyzdWJSrSceGGs82grg=";
+  };
+
+  propagatedBuildInputs = [
+    grenier
+    pprint
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "A library for printing OCaml values with sharing";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/let-def/cmon";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 875be280bdef..fddce73cef99 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -271,6 +271,8 @@ let
 
         cmdliner_1 = cmdliner.override { version = "1.3.0"; };
 
+        cmon = callPackage ../development/ocaml-modules/cmon { };
+
         cohttp = callPackage ../development/ocaml-modules/cohttp { };
 
         cohttp_5_3 = cohttp.overrideAttrs (_: {
