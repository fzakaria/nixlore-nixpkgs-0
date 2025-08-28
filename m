From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.bstr: init at 0.0.2
Date: Thu, 28 Aug 2025 06:06:51 +0000
Message-ID: <437795.patch.c6bcb7dfb188@nixpkgs.nixlore.dev>
In-Reply-To: <437795@nixpkgs.nixlore.dev>
References: <437795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437795/commits/c6bcb7dfb18861ed106239dbf062f027b5e4e862
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/bstr/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/bstr/default.nix

diff --git a/pkgs/development/ocaml-modules/bstr/default.nix b/pkgs/development/ocaml-modules/bstr/default.nix
new file mode 100644
index 000000000000..37e342db4400
--- /dev/null
+++ b/pkgs/development/ocaml-modules/bstr/default.nix
@@ -0,0 +1,24 @@
+{
+  fetchurl,
+  buildDunePackage,
+  lib,
+}:
+
+buildDunePackage rec {
+  pname = "bstr";
+  version = "0.0.2";
+
+  minimalOCamlVersion = "4.13";
+
+  src = fetchurl {
+    url = "https://github.com/robur-coop/bstr/releases/download/v${version}/bstr-${version}.tbz";
+    hash = "sha256-/zvzCBzT014OesTmxGBDB98ZRU++YNDLUZ8uaDK3keM=";
+  };
+
+  meta = {
+    description = "A simple library for bigstrings";
+    homepage = "https://git.robur.coop/robur/bstr";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f025e1cfd9f6..2be1c4535a94 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -145,6 +145,8 @@ let
 
         brr = callPackage ../development/ocaml-modules/brr { };
 
+        bstr = callPackage ../development/ocaml-modules/bstr { };
+
         bwd = callPackage ../development/ocaml-modules/bwd { };
 
         bytesrw = callPackage ../development/ocaml-modules/bytesrw { };
