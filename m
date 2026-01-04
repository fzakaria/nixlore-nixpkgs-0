From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipperposition: init at 2.1-unstable-2024-02-08
Date: Sun, 04 Jan 2026 15:15:46 +0000
Message-ID: <476874.patch.dbc4a70daa7e@nixpkgs.nixlore.dev>
In-Reply-To: <476874@nixpkgs.nixlore.dev>
References: <476874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476874/commits/dbc4a70daa7ea4755493db7a7d60b929fb3dca7b
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zipperposition/package.nix | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/zi/zipperposition/package.nix

diff --git a/pkgs/by-name/zi/zipperposition/package.nix b/pkgs/by-name/zi/zipperposition/package.nix
new file mode 100644
index 000000000000..7096bead775e
--- /dev/null
+++ b/pkgs/by-name/zi/zipperposition/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocamlPackages,
+}:
+
+ocamlPackages.buildDunePackage {
+  pname = "zipperposition";
+  version = "2.1-unstable-2024-02-08";
+
+  src = fetchFromGitHub {
+    owner = "sneeuwballen";
+    repo = "zipperposition";
+    rev = "050072e01d8539f9126993482b595e09f921f66a";
+    hash = "sha256-GoZO2hRZgh1qydlR+Uq4TprcPG9s7ge1N0Z2ilQ5x/w=";
+  };
+
+  nativeBuildInputs = with ocamlPackages; [
+    menhir
+  ];
+
+  propagatedBuildInputs = with ocamlPackages; [
+    zarith
+    containers
+    containers-data
+    msat
+    iter
+    mtime
+    oseq
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    dune build -p logtk,libzipperposition,zipperposition,zipperposition-tools ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    dune install --prefix $out --libdir $OCAMLFIND_DESTDIR logtk libzipperposition zipperposition zipperposition-tools
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  checkInputs = with ocamlPackages; [
+    alcotest
+    qcheck-core
+    qcheck-alcotest
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    dune runtest -p logtk,libzipperposition,zipperposition,zipperposition-tools ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Superposition prover for full first order logic";
+    homepage = "https://github.com/sneeuwballen/zipperposition";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.DieracDelta ];
+    mainProgram = "zipperposition";
+    platforms = lib.platforms.all;
+  };
+}
