From: "Hugo Martel" <hugo.martel@ens-lyon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rocqide: init at 9.1.1
Date: Thu, 23 Jul 2026 19:41:10 +0000
Message-ID: <544993.patch.d58d659972a2@nixpkgs.nixlore.dev>
In-Reply-To: <544993@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993/commits/d58d659972a213e46850b03771c4d9eb4c927cc1
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/rocqide/default.nix          | 121 ++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |   1 +
 2 files changed, 122 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/rocqide/default.nix

diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
new file mode 100644
index 000000000000..cce313e96ab6
--- /dev/null
+++ b/pkgs/development/rocq-modules/rocqide/default.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  makeDesktopItem,
+  copyDesktopItems,
+  wrapGAppsHook3,
+  glib,
+  adwaita-icon-theme,
+  mkRocqDerivation,
+  rocq-core,
+  rocqPackages_9_0,
+  rocqPackages_9_1,
+  rocqPackages_9_2,
+  rocqPackages_9_3,
+  rocqide-server,
+  version ? null,
+}:
+
+let
+  pname = "rocqide";
+in
+mkRocqDerivation {
+  inherit pname;
+  owner = "rocq-prover";
+  repo = "rocq";
+
+  inherit version;
+  defaultVersion =
+    let
+      case = case: out: { inherit case out; };
+    in
+    with lib.versions;
+    lib.switch rocq-core.version [
+      (case (isEq "9.3") "9.3.0")
+      (case (isEq "9.2") "9.2.0")
+      (case (isEq "9.1") "9.1.1")
+      (case (isEq "9.0") "9.0.1")
+    ] null;
+  releaseRev = v: "V${v}";
+  # NOTE: directly reusing `rocq-core.src` falls into the `case = isString` of
+  # the mkRocqDerivation fetcher, causing to set the package version as "dev"
+
+  # Same repository (and release hashes) as rocq-core
+  release = {
+    "9.0.1".sha256 = rocqPackages_9_0.rocq-core.src.hash;
+    "9.1.1".sha256 = rocqPackages_9_1.rocq-core.src.hash;
+    "9.2.0".sha256 = rocqPackages_9_2.rocq-core.src.hash;
+    "9.3.0".sha256 = rocqPackages_9_3.rocq-core.src.hash;
+  };
+
+  postPatch = ''
+    patchShebangs dev/tools/
+    # RocqIDE relies on the `coqidetop` binary being available at runtime
+    # Patch RocqIDE looking for coqidetop in its install directory
+    # <https://github.com/rocq-prover/rocq/blob/6df5ae331262750d9fc2d115dd2198a6373e4dd0/ide/rocqide/ideutils.ml#L409>
+    substituteInPlace ide/rocqide/ideutils.ml \
+      --replace-fail 'System.get_toplevel_path "coqidetop"' '"${lib.getExe rocqide-server}"'
+  '';
+
+  prefixKey = "-prefix ";
+
+  useDune = true;
+  opam-name = pname;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    rocq-core.ocamlPackages.lablgtk3-sourceview3
+    glib
+    adwaita-icon-theme
+    rocqide-server
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    dune runtest -p ${pname} -j $NIX_BUILD_CORES
+    runHook postCheck
+  '';
+
+  # Override the whole installPhase since useDune=true still uses broken `coq`
+  # related commands that fail currently
+  # https://github.com/NixOS/nixpkgs/blob/69cfa0e28f8d311dfe4e543e6b43eda2af9c374f/pkgs/build-support/rocq/default.nix#L256
+  installPhase = ''
+    runHook preInstall
+    dune install --prefix $out ${pname}
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/share/pixmaps"
+    ln -s "$out/share/coq/coq.png" "$out/share/pixmaps/"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "rocqide";
+      icon = "coq";
+      desktopName = "RocqIDE";
+      comment = "Graphical interface for the Rocq Prover";
+      categories = [
+        "Development"
+        "Science"
+        "Math"
+        "IDE"
+        "GTK"
+      ];
+    })
+  ];
+
+  meta = {
+    homepage = "https://rocq-prover.org";
+    description = "RocqIDE user interface for the Rocq Prover";
+    mainProgram = "rocqide";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ hugomartel ];
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index a01393c08fbb..77b5ee3354f1 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -221,6 +221,7 @@ let
       rocq-elpi = callPackage ../development/rocq-modules/rocq-elpi { };
       coq-elpi = self.rocq-elpi;
       rocqide-server = callPackage ../development/rocq-modules/rocqide-server { };
+      rocqide = callPackage ../development/rocq-modules/rocqide { };
       rocqnavi = callPackage ../development/rocq-modules/rocqnavi { };
       RustExtraction = callPackage ../development/rocq-modules/RustExtraction { };
       semantics = callPackage ../development/rocq-modules/semantics { };
