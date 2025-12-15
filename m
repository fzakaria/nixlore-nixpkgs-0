From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.markdown: init at 0.2.1
Date: Mon, 15 Dec 2025 11:40:55 +0000
Message-ID: <471009.patch.1fdae6814c08@nixpkgs.nixlore.dev>
In-Reply-To: <471009@nixpkgs.nixlore.dev>
References: <471009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471009/commits/1fdae6814c08e29389378f261dafa36b52dfd102
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c474ba64f0dd8c148693d0b16e4c4402f5d5046)
---
 .../ocaml-modules/markdown/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/markdown/default.nix

diff --git a/pkgs/development/ocaml-modules/markdown/default.nix b/pkgs/development/ocaml-modules/markdown/default.nix
new file mode 100644
index 000000000000..728f23a58c8a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/markdown/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  batteries,
+  tyxml,
+  ounit2,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "markdown";
+  version = "0.2.1";
+
+  src = fetchurl {
+    url = "https://github.com/gildor478/ocaml-markdown/releases/download/v${finalAttrs.version}/markdown-v${finalAttrs.version}.tbz";
+    hash = "sha256-nFdbdK0UIpqwiYGaNIoaj0UwI7/PHCDrxfxHNDYj3l4=";
+  };
+
+  propagatedBuildInputs = [
+    batteries
+    tyxml
+  ];
+
+  doCheck = true;
+
+  checkInputs = [ ounit2 ];
+
+  meta = {
+    homepage = "https://github.com/gildor478/ocaml-markdown";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+    description = "Markdown parser and printer";
+  };
+
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 93523d746c51..e88ff773a6ae 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1136,6 +1136,8 @@ let
           inherit (pkgs) mariadb;
         };
 
+        markdown = callPackage ../development/ocaml-modules/markdown { };
+
         markup = callPackage ../development/ocaml-modules/markup { };
 
         mccs = callPackage ../development/ocaml-modules/mccs { };
