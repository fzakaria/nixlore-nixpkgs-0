From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.caqti-miou: init at 2.2.4
Date: Thu, 26 Mar 2026 12:54:27 +0000
Message-ID: <503736.patch.c5adb8ac2db9@nixpkgs.nixlore.dev>
In-Reply-To: <503736@nixpkgs.nixlore.dev>
References: <503736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503736/commits/c5adb8ac2db96371a63bcef342b72cf441abcff6
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/caqti/miou.nix | 23 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/caqti/miou.nix

diff --git a/pkgs/development/ocaml-modules/caqti/miou.nix b/pkgs/development/ocaml-modules/caqti/miou.nix
new file mode 100644
index 000000000000..ba7edc16ac61
--- /dev/null
+++ b/pkgs/development/ocaml-modules/caqti/miou.nix
@@ -0,0 +1,23 @@
+{
+  buildDunePackage,
+  caqti,
+  logs,
+  miou,
+}:
+
+buildDunePackage {
+  pname = "caqti-miou";
+  inherit (caqti) version src;
+
+  minimalOCamlVersion = "5.1";
+
+  propagatedBuildInputs = [
+    caqti
+    logs
+    miou
+  ];
+
+  meta = caqti.meta // {
+    description = "Miou support for Caqti";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9c772d078b05..b57a74e05ce7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -221,6 +221,8 @@ let
 
         caqti-lwt = callPackage ../development/ocaml-modules/caqti/lwt.nix { };
 
+        caqti-miou = callPackage ../development/ocaml-modules/caqti/miou.nix { };
+
         caqti-type-calendar = callPackage ../development/ocaml-modules/caqti/type-calendar.nix { };
 
         carton = callPackage ../development/ocaml-modules/carton {
