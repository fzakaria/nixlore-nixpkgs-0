From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dockerfile: init at 8.3.2
Date: Tue, 14 Oct 2025 05:36:16 +0000
Message-ID: <451875.patch.b692ac387710@nixpkgs.nixlore.dev>
In-Reply-To: <451875@nixpkgs.nixlore.dev>
References: <451875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451875/commits/b692ac3877104534238eca8b5c6ddd561ad1a807
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://www.ocurrent.org/ocaml-dockerfile/dockerfile/Dockerfile/index.html
Source: https://github.com/ocurrent/ocaml-dockerfile

Ocaml library for creating a Dockerfile

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ocaml-modules/dockerfile/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/dockerfile/default.nix

diff --git a/pkgs/development/ocaml-modules/dockerfile/default.nix b/pkgs/development/ocaml-modules/dockerfile/default.nix
new file mode 100644
index 000000000000..f052e9be0e40
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dockerfile/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+  fmt,
+  ppx_sexp_conv,
+  sexplib,
+  alcotest,
+}:
+
+buildDunePackage rec {
+  pname = "dockerfile";
+  version = "8.3.2";
+
+  src = fetchFromGitHub {
+    owner = "ocurrent";
+    repo = "ocaml-dockerfile";
+    tag = version;
+    hash = "sha256-L4TjCf8SaNMxqkrr+AoL/Lx2oWgf2owJFs26lu68ejs=";
+  };
+
+  propagatedBuildInputs = [
+    fmt
+    ppx_sexp_conv
+    sexplib
+  ];
+
+  checkInputs = [
+    alcotest
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Interface for creating Dockerfiles";
+    homepage = "https://www.ocurrent.org/ocaml-dockerfile/dockerfile/Dockerfile/index.html";
+    downloadPage = "https://github.com/ocurrent/ocaml-dockerfile";
+    changelog = "https://github.com/ocurrent/ocaml-dockerfile/blob/v${version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b67b7bd0b607..bf72069a33ee 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -418,6 +418,8 @@ let
 
         dnssec = callPackage ../development/ocaml-modules/dns/dnssec.nix { };
 
+        dockerfile = callPackage ../development/ocaml-modules/dockerfile { };
+
         dolmen = callPackage ../development/ocaml-modules/dolmen { };
 
         dolmen_loop = callPackage ../development/ocaml-modules/dolmen/loop.nix { };
