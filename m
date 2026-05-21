From: "Darkone Linux" <darkone@darkone.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] not-ocamlfind: init at 0.14
Date: Thu, 21 May 2026 18:32:41 +0000
Message-ID: <522751.patch.91511e516416@nixpkgs.nixlore.dev>
In-Reply-To: <522751@nixpkgs.nixlore.dev>
References: <522751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522751/commits/91511e5164164da9717b7d5bb721f8b9614b2267
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/not-ocamlfind/package.nix | 62 +++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/no/not-ocamlfind/package.nix

diff --git a/pkgs/by-name/no/not-ocamlfind/package.nix b/pkgs/by-name/no/not-ocamlfind/package.nix
new file mode 100644
index 000000000000..2c5418b1a928
--- /dev/null
+++ b/pkgs/by-name/no/not-ocamlfind/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ocamlPackages,
+}:
+
+let
+  inherit (ocamlPackages)
+    ocaml
+    findlib
+    fmt
+    ocamlgraph
+    camlp-streams
+    rresult
+    ;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "not-ocamlfind";
+  version = "0.14";
+
+  src = fetchFromGitHub {
+    owner = "chetmurthy";
+    repo = "not-ocamlfind";
+    rev = finalAttrs.version;
+    hash = "sha256-5hw2oIgZGFVELVgja+vmRx+7vacnFaYDS5FKYe+87nY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    ocaml
+    findlib
+  ];
+
+  buildInputs = [
+    fmt
+    ocamlgraph
+    camlp-streams
+    rresult
+  ];
+
+  configurePhase = ''
+    ./configure \
+      -bindir $out/bin \
+      -config ${findlib}/etc/findlib.conf
+  '';
+
+  preInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib
+  '';
+
+  meta = with lib; {
+    description = "Stub ocamlfind for building camlp5 without findlib dependency";
+    homepage = "https://github.com/chetmurthy/not-ocamlfind";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = [ lib.maintainers.darkone ];
+  };
+})
