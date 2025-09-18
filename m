From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.multipart_form-eio: init at 0.7.0
Date: Thu, 18 Sep 2025 05:28:51 +0000
Message-ID: <443949.patch.a118b34a570c@nixpkgs.nixlore.dev>
In-Reply-To: <443949@nixpkgs.nixlore.dev>
References: <443949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443949/commits/a118b34a570c96485b8d6cc292651a8610d455da
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/multipart_form/eio.nix      | 22 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/multipart_form/eio.nix

diff --git a/pkgs/development/ocaml-modules/multipart_form/eio.nix b/pkgs/development/ocaml-modules/multipart_form/eio.nix
new file mode 100644
index 000000000000..c80fcb0de1bf
--- /dev/null
+++ b/pkgs/development/ocaml-modules/multipart_form/eio.nix
@@ -0,0 +1,22 @@
+{
+  buildDunePackage,
+  multipart_form,
+  angstrom,
+  bigstringaf,
+  eio,
+  ke,
+}:
+
+buildDunePackage {
+  pname = "multipart_form-eio";
+
+  inherit (multipart_form) version src meta;
+
+  propagatedBuildInputs = [
+    angstrom
+    bigstringaf
+    eio
+    ke
+    multipart_form
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8b2548dc0d8c..0f12c348e384 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1339,6 +1339,8 @@ let
 
         multipart_form = callPackage ../development/ocaml-modules/multipart_form { };
 
+        multipart_form-eio = callPackage ../development/ocaml-modules/multipart_form/eio.nix { };
+
         multipart_form-lwt = callPackage ../development/ocaml-modules/multipart_form/lwt.nix { };
 
         multipart-form-data = callPackage ../development/ocaml-modules/multipart-form-data { };
