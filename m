From: "t520z520" <t520_z520@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sail-isa: init at 0.20.3
Date: Sun, 22 Nov 2026 12:05:27 +0000
Message-ID: <591718.patch.18d2ab323601@nixpkgs.nixlore.dev>
In-Reply-To: <591718@nixpkgs.nixlore.dev>
References: <591718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591718/commits/18d2ab3236010912eacc9a640cc0b4fa4f433c35
X-GitHub-Login: t520z520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Gemini 4 Hydrogen)
Signed-off-by: t520z520 <t520_z520@outlook.com>
---
 pkgs/by-name/sa/sail-isa/package.nix | 93 ++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/sa/sail-isa/package.nix

diff --git a/pkgs/by-name/sa/sail-isa/package.nix b/pkgs/by-name/sa/sail-isa/package.nix
new file mode 100644
index 000000000000..b96fa24ff2ba
--- /dev/null
+++ b/pkgs/by-name/sa/sail-isa/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocamlPackages,
+  ott,
+  gmp,
+  z3,
+  makeWrapper,
+}:
+
+let
+  # All packages defined in dune-project; backends are marked :post in sail.opam
+  # so we build and install all of them together for dune-site plugin loading.
+  sailPackages = [
+    "sail_maker"
+    "libsail"
+    "sail_ocaml_backend"
+    "sail_c_backend"
+    "sail_smt_backend"
+    "sail_sv_backend"
+    "sail_lem_backend"
+    "sail_coq_backend"
+    "sail_lean_backend"
+    "sail_output"
+    "sail_latex_backend"
+    "sail_doc_backend"
+    "sail"
+  ];
+  packageList = lib.concatStringsSep "," sailPackages;
+in
+ocamlPackages.buildDunePackage (finalAttrs: {
+  pname = "sail-isa";
+  version = "0.20.3";
+
+  src = fetchFromGitHub {
+    owner = "rems-project";
+    repo = "sail";
+    tag = finalAttrs.version;
+    hash = "sha256-Wf2DJG5uA8JThQcgjzeiOsl6gtG8C2O1S0Q9CpqFuQA=";
+  };
+
+  outputs = [ "out" ];
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    ott
+    makeWrapper
+    ocamlPackages.lem
+    ocamlPackages.menhir
+  ];
+
+  propagatedBuildInputs = [
+    gmp
+    ocamlPackages.base64
+    ocamlPackages.dune-site
+    ocamlPackages.lem
+    ocamlPackages.linenoise
+    ocamlPackages.linksem
+    ocamlPackages.menhirLib
+    ocamlPackages.omd
+    ocamlPackages.pprint
+    ocamlPackages.yojson
+    ocamlPackages.zarith
+  ];
+
+  # Avoid `dune subst` failing in a git-less Nix sandbox; version is already in dune-project.
+  dontUseDuneSubst = true;
+
+  buildPhase = ''
+    runHook preBuild
+    dune build -p ${packageList} -j $NIX_BUILD_CORES
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    dune install --prefix=$out --libdir=$OCAMLFIND_DESTDIR ${lib.concatStringsSep " " sailPackages}
+    wrapProgram $out/bin/sail \
+      --prefix PATH : ${lib.makeBinPath [ z3 ]}
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Sail ISA specification language and compiler";
+    homepage = "https://github.com/rems-project/sail";
+    license = lib.licenses.bsd2;
+    mainProgram = "sail";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ t520z520 ];
+  };
+})
