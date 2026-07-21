From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.grenier: init at 0.16
Date: Tue, 21 Jul 2026 14:00:41 +0000
Message-ID: <544232.patch.35ed2cb3c0bd@nixpkgs.nixlore.dev>
In-Reply-To: <544232@nixpkgs.nixlore.dev>
References: <544232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544232/commits/35ed2cb3c0bd67f315700493f139d3e58c64dd25
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83fa4e3e72dd98e7f649a3d20ebb6c0c71b3b3f4)
---
 .../ocaml-modules/grenier/default.nix         | 22 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/grenier/default.nix

diff --git a/pkgs/development/ocaml-modules/grenier/default.nix b/pkgs/development/ocaml-modules/grenier/default.nix
new file mode 100644
index 000000000000..88f50619d7c6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/grenier/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "grenier";
+  version = "0.16";
+  src = fetchurl {
+    url = "https://github.com/let-def/grenier/releases/download/v${finalAttrs.version}/grenier-${finalAttrs.version}.tbz";
+    hash = "sha256-j9Iqv59FicIGAIZU+p7rsc9KWHN+uzQTjGcJUg82t18=";
+  };
+
+  doCheck = true;
+
+  meta = {
+    description = "A collection of various algorithms in OCaml";
+    license = lib.licenses.isc;
+    homepage = "https://github.com/let-def/grenier";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5f2578b2e9a9..4cde20b23f99 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -788,6 +788,8 @@ let
 
         graphql_ppx = callPackage ../development/ocaml-modules/graphql_ppx { };
 
+        grenier = callPackage ../development/ocaml-modules/grenier { };
+
         gsl = callPackage ../development/ocaml-modules/gsl {
           inherit (pkgs) gsl;
         };
