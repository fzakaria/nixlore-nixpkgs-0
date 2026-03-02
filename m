From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mparser-re: init at 1.3
Date: Mon, 02 Mar 2026 20:39:12 +0000
Message-ID: <495950.patch.80366561d0da@nixpkgs.nixlore.dev>
In-Reply-To: <495950@nixpkgs.nixlore.dev>
References: <495950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495950/commits/80366561d0da383177268f595605c41686f09378
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mparser/re.nix | 19 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mparser/re.nix

diff --git a/pkgs/development/ocaml-modules/mparser/re.nix b/pkgs/development/ocaml-modules/mparser/re.nix
new file mode 100644
index 000000000000..8e18f2a19528
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mparser/re.nix
@@ -0,0 +1,19 @@
+{
+  buildDunePackage,
+  mparser,
+  re,
+}:
+
+buildDunePackage {
+  pname = "mparser-re";
+  inherit (mparser) src version;
+
+  propagatedBuildInputs = [
+    mparser
+    re
+  ];
+
+  meta = mparser.meta // {
+    description = "MParser plugin: RE-based regular expressions";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 689501fd0c6f..4291d4e63904 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1371,6 +1371,8 @@ let
 
         mparser-pcre = callPackage ../development/ocaml-modules/mparser/pcre.nix { };
 
+        mparser-re = callPackage ../development/ocaml-modules/mparser/re.nix { };
+
         msgpck = callPackage ../development/ocaml-modules/msgpck { };
 
         mrmime = callPackage ../development/ocaml-modules/mrmime { };
