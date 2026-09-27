From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/62] isabelleComponents.prismjs: init at 1.30.0
Date: Sun, 27 Sep 2026 12:05:43 +0000
Message-ID: <567461.patch.f8ce0569c3db@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/f8ce0569c3db7c05af21f6039e2c037f65fb7f4e
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  5 +++-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/prismjs/default.nix | 27 +++++++++++++++++++
 3 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/prismjs/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index f530283492bc..9748647dd8bb 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.minisat
     isabelleComponents.mlton
     isabelleComponents.pdfjs
+    isabelleComponents.prismjs
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -153,6 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/pdfjs-5.4.394' '${isabelleComponents.pdfjs.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
+      --replace-fail 'contrib/prismjs-1.30.0' '${isabelleComponents.prismjs.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
       --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
@@ -172,7 +174,8 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
-           contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394
+           contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
+           contrib/prismjs-1.30.0
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 68fe750e41e7..b2143e30618b 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -35,6 +35,7 @@ lib.makeScope newScope (self: {
   opam = self.callPackage ./opam { };
   pdfjs = self.callPackage ./pdfjs { };
   polyml = self.callPackage ./polyml { };
+  prismjs = self.callPackage ./prismjs { };
   scala = self.callPackage ./scala { };
   setup = self.callPackage ./setup { };
   sha1 = self.callPackage ./sha1 { };
diff --git a/pkgs/by-name/is/isabelleComponents/prismjs/default.nix b/pkgs/by-name/is/isabelleComponents/prismjs/default.nix
new file mode 100644
index 000000000000..363f586c343e
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/prismjs/default.nix
@@ -0,0 +1,27 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  writeTextFile,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "prismjs";
+  version = "1.30.0";
+
+  src = fetchFromGitHub {
+    owner = "PrismJS";
+    repo = "prism";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/UcqbqnO84SnC51eVLBZyUJfPWfNliKoHwGwJoSVS24=";
+  };
+
+  npmDepsHash = "sha256-CYTWO6ZxSRq0LNTi12/UyI1opdu6npg05eDE2mAOMy8=";
+
+  passthru.settings = writeTextFile {
+    name = "prismjs-settings";
+    text = ''
+      ISABELLE_PRISMJS_HOME="${finalAttrs.finalPackage}/lib/node_modules/prismjs"
+    '';
+    destination = "/etc/settings";
+  };
+})
