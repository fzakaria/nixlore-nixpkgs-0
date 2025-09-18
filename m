From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.multipart_form-miou: init at 0.7.0
Date: Thu, 18 Sep 2025 05:28:52 +0000
Message-ID: <443949.patch.a883bf082608@nixpkgs.nixlore.dev>
In-Reply-To: <443949@nixpkgs.nixlore.dev>
References: <443949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443949/commits/a883bf082608738a6346869535636ae9897060a7
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/multipart_form/miou.nix        | 16 ++++++++++++++++
 pkgs/top-level/ocaml-packages.nix                |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/multipart_form/miou.nix

diff --git a/pkgs/development/ocaml-modules/multipart_form/miou.nix b/pkgs/development/ocaml-modules/multipart_form/miou.nix
new file mode 100644
index 000000000000..6be273440395
--- /dev/null
+++ b/pkgs/development/ocaml-modules/multipart_form/miou.nix
@@ -0,0 +1,16 @@
+{
+  buildDunePackage,
+  multipart_form,
+  miou,
+}:
+
+buildDunePackage {
+  pname = "multipart_form-miou";
+
+  inherit (multipart_form) version src meta;
+
+  propagatedBuildInputs = [
+    miou
+    multipart_form
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0f12c348e384..f884a3d7ad7f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1343,6 +1343,8 @@ let
 
         multipart_form-lwt = callPackage ../development/ocaml-modules/multipart_form/lwt.nix { };
 
+        multipart_form-miou = callPackage ../development/ocaml-modules/multipart_form/miou.nix { };
+
         multipart-form-data = callPackage ../development/ocaml-modules/multipart-form-data { };
 
         mustache = callPackage ../development/ocaml-modules/mustache { };
