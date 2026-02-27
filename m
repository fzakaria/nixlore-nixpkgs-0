From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pacomb: init at 1.4.3
Date: Fri, 27 Feb 2026 12:18:48 +0000
Message-ID: <494796.patch.7f5616d2e5ae@nixpkgs.nixlore.dev>
In-Reply-To: <494796@nixpkgs.nixlore.dev>
References: <494796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494796/commits/7f5616d2e5ae9b8f671da617eb41f7cdca6f15e2
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/pacomb/default.nix          | 32 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/pacomb/default.nix

diff --git a/pkgs/development/ocaml-modules/pacomb/default.nix b/pkgs/development/ocaml-modules/pacomb/default.nix
new file mode 100644
index 000000000000..05539235afd5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/pacomb/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  ppxlib,
+  stdlib-shims,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "pacomb";
+  version = "1.4.3";
+  src = fetchFromGitHub {
+    owner = "craff";
+    repo = "pacomb";
+    tag = finalAttrs.version;
+    hash = "sha256-iS5H/xnMqZjSvrvj5YkBP8j/ChIn/xbQ9xa7WipBUvQ=";
+  };
+  buildInputs = [
+    ppxlib
+  ];
+  propagatedBuildInputs = [
+    stdlib-shims
+  ];
+  minimalOCamlVersion = "5.3";
+
+  meta = {
+    description = "Parsing library based on combinators and ppx extension to write languages";
+    homepage = "https://github.com/craff/pacomb";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ redianthus ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 04d368e4c4c4..1d7fe1f0d38d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1689,6 +1689,8 @@ let
 
         ### P ###
 
+        pacomb = callPackage ../development/ocaml-modules/pacomb { };
+
         paf = callPackage ../development/ocaml-modules/paf { };
 
         paf-cohttp = callPackage ../development/ocaml-modules/paf/cohttp.nix {
