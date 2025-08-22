From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.multicore-magic-dscheck: init at ocamlPackages.multicore-magic.version
Date: Fri, 22 Aug 2025 11:43:49 +0000
Message-ID: <435860.patch.00936c62961a@nixpkgs.nixlore.dev>
In-Reply-To: <435860@nixpkgs.nixlore.dev>
References: <435860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435860/commits/00936c62961a2303cfd9f620d6b6666c3a297fb3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/multicore-magic/dscheck.nix | 20 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/multicore-magic/dscheck.nix

diff --git a/pkgs/development/ocaml-modules/multicore-magic/dscheck.nix b/pkgs/development/ocaml-modules/multicore-magic/dscheck.nix
new file mode 100644
index 000000000000..28b36b422bc0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/multicore-magic/dscheck.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  buildDunePackage,
+  dscheck,
+  multicore-magic,
+}:
+
+buildDunePackage {
+  pname = "multicore-magic-dscheck";
+
+  inherit (multicore-magic) src version;
+
+  propagatedBuildInputs = [
+    dscheck
+  ];
+
+  meta = multicore-magic.meta // {
+    description = "Implementation of multicore-magic API using the atomic module of DScheck to make DScheck tests possible in libraries using multicore-magic";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f82442ec2c34..5d74adccdaa9 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1323,6 +1323,7 @@ let
         multicore-bench = callPackage ../development/ocaml-modules/multicore-bench { };
 
         multicore-magic = callPackage ../development/ocaml-modules/multicore-magic { };
+        multicore-magic-dscheck = callPackage ../development/ocaml-modules/multicore-magic/dscheck.nix { };
 
         multipart_form = callPackage ../development/ocaml-modules/multipart_form { };
 
