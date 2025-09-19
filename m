From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] coq-lsp: init at 0.2.3+8.17
Date: Fri, 19 Sep 2025 08:14:44 +0000
Message-ID: <444262.patch.c698fa480964@nixpkgs.nixlore.dev>
In-Reply-To: <444262@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262/commits/c698fa480964dbca1aed153131e3af7182db93ae
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coq-lsp/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/co/coq-lsp/package.nix

diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
new file mode 100644
index 000000000000..41fc662cc5cb
--- /dev/null
+++ b/pkgs/by-name/co/coq-lsp/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  coq_8_20,
+  makeWrapper,
+  ocamlPackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "coq-lsp";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "ejgallego";
+    repo = "coq-lsp";
+    rev = "0.2.3+8.20";
+    hash = "sha256-TUVS8jkgf1MMOOx5y70OaeZkdIgdgmyGQ2/zKxeplEk=";
+  };
+
+  nativeBuildInputs = with coq_8_20.ocamlPackages; [
+    ocaml
+    dune_3
+    findlib
+    makeWrapper
+  ];
+
+  buildInputs = [
+    coq_8_20
+  ]
+  ++ (with coq_8_20.ocamlPackages; [
+    cmdliner
+    dune-build-info
+    menhir
+    ppx_compare
+    ppx_deriving
+    ppx_deriving_yojson
+    ppx_hash
+    ppx_import
+    ppx_sexp_conv
+    result
+    sexplib
+    uri
+    yojson
+  ]);
+
+  buildPhase = ''
+    runHook preBuild
+    dune build -p ${pname} @install
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    dune install -p ${pname} --prefix=$out --libdir $OCAMLFIND_DESTDIR
+    wrapProgram $out/bin/coq-lsp --prefix OCAMLPATH : $OCAMLPATH --prefix PATH : ${lib.makeBinPath [ coq_8_20 ]}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Language Server Protocol implementation for Coq";
+    longDescription = ''
+      coq-lsp is a Language Server Protocol (LSP) implementation for the Coq
+      proof assistant. It provides modern IDE features like syntax highlighting,
+      error reporting, completion, and incremental compilation for Coq files.
+    '';
+    homepage = "https://github.com/ejgallego/coq-lsp";
+    changelog = "https://github.com/ejgallego/coq-lsp/blob/0.2.3+8.20/CHANGES.md";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ thomasjm ];
+    platforms = platforms.unix;
+    mainProgram = "coq-lsp";
+  };
+}
