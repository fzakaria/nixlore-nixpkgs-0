From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mparser-re: init at 1.3
Date: Fri, 06 Mar 2026 10:20:28 +0000
Message-ID: <497166.patch.2db5602d052f@nixpkgs.nixlore.dev>
In-Reply-To: <497166@nixpkgs.nixlore.dev>
References: <497166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497166/commits/2db5602d052ff8fee5c8f4c6024163c1ec4cdccc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 80366561d0da383177268f595605c41686f09378)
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
index 456928b21bb2..6cf600d736aa 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1321,6 +1321,8 @@ let
 
         mparser-pcre = callPackage ../development/ocaml-modules/mparser/pcre.nix { };
 
+        mparser-re = callPackage ../development/ocaml-modules/mparser/re.nix { };
+
         msgpck = callPackage ../development/ocaml-modules/msgpck { };
 
         mrmime = callPackage ../development/ocaml-modules/mrmime { };
