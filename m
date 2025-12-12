From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.markdown: init at 0.2.1
Date: Fri, 12 Dec 2025 15:19:13 +0000
Message-ID: <470167.patch.7c474ba64f0d@nixpkgs.nixlore.dev>
In-Reply-To: <470167@nixpkgs.nixlore.dev>
References: <470167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470167/commits/7c474ba64f0dd8c148693d0b16e4c4402f5d5046
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 1d8c79728cfe..f5323c15fb2c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1136,6 +1136,8 @@ let
           inherit (pkgs) mariadb;
         };
 
+        markdown = callPackage ../development/ocaml-modules/markdown { };
+
         markup = callPackage ../development/ocaml-modules/markup { };
 
         mccs = callPackage ../development/ocaml-modules/mccs { };
