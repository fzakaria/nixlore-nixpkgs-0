From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.lrgrep: init at 0.9
Date: Tue, 21 Jul 2026 14:00:43 +0000
Message-ID: <544232.patch.494d1760400f@nixpkgs.nixlore.dev>
In-Reply-To: <544232@nixpkgs.nixlore.dev>
References: <544232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544232/commits/494d1760400ff6acf18089f5362adc14cda8d945
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37e7405d97d295f5f67c1d1c957ccb7d4e202b1e)
---
 .../ocaml-modules/lrgrep/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/lrgrep/default.nix

diff --git a/pkgs/development/ocaml-modules/lrgrep/default.nix b/pkgs/development/ocaml-modules/lrgrep/default.nix
new file mode 100644
index 000000000000..7a51a78d623f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/lrgrep/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  menhir,
+  cmon,
+  menhirLib,
+  menhirSdk,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "lrgrep";
+  version = "0.9";
+
+  minimalOCamlVersion = "4.14";
+
+  src = fetchurl {
+    url = "https://github.com/let-def/lrgrep/releases/download/v${finalAttrs.version}/lrgrep-${finalAttrs.version}.tbz";
+    hash = "sha256-5T3hLkxcvmvKAGQ1kyZrT5+i4/ahOBle7/ekMp9cHHU=";
+  };
+
+  nativeBuildInputs = [ menhir ];
+
+  propagatedBuildInputs = [
+    cmon
+    menhirLib
+    menhirSdk
+  ];
+
+  doCheck = true;
+
+  meta = {
+    license = lib.licenses.isc;
+    description = "Detailed error messages for Menhir-generated parsers";
+    homepage = "https://github.com/let-def/lrgrep";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index cd5d7b34f066..a2221f074e57 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1155,6 +1155,8 @@ let
 
         lreplay = callPackage ../development/ocaml-modules/lreplay { };
 
+        lrgrep = callPackage ../development/ocaml-modules/lrgrep { };
+
         lru = callPackage ../development/ocaml-modules/lru { };
 
         lsp = callPackage ../development/ocaml-modules/ocaml-lsp/lsp.nix { };
