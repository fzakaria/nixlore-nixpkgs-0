From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frama-c: add frama-c.withPlugins
Date: Thu, 12 Nov 2026 16:16:06 +0000
Message-ID: <587258.patch.7b3b5b7909df@nixpkgs.nixlore.dev>
In-Reply-To: <587258@nixpkgs.nixlore.dev>
References: <587258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587258/commits/7b3b5b7909dfa6aacc2bdd064b0f1c3f92300f91
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frama-c/package.nix      |  3 ++
 pkgs/by-name/fr/frama-c/with-plugins.nix | 49 ++++++++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/fr/frama-c/with-plugins.nix

diff --git a/pkgs/by-name/fr/frama-c/package.nix b/pkgs/by-name/fr/frama-c/package.nix
index e95a88145bf4..ce1a66c6d0b9 100644
--- a/pkgs/by-name/fr/frama-c/package.nix
+++ b/pkgs/by-name/fr/frama-c/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   darwin,
   fetchzip,
   makeBinaryWrapper,
@@ -112,6 +113,8 @@ stdenv.mkDerivation (finalAttrs: {
         --prefix OCAMLPATH : ${ocamlPath}:$out/lib/
     '';
 
+  passthru.withPlugins = callPackage ./with-plugins.nix { };
+
   meta = {
     description = "Extensible and collaborative platform dedicated to source-code analysis of C software";
     longDescription = ''
diff --git a/pkgs/by-name/fr/frama-c/with-plugins.nix b/pkgs/by-name/fr/frama-c/with-plugins.nix
new file mode 100644
index 000000000000..05e7712d61fb
--- /dev/null
+++ b/pkgs/by-name/fr/frama-c/with-plugins.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  runCommandCC,
+  makeBinaryWrapper,
+  frama-c,
+  why3,
+  ocamlPackages,
+}:
+
+{
+  plugins ? [ ],
+  provers ? [ ],
+}:
+
+let
+  why3WithProvers = why3.withProvers provers;
+
+  duneDirLocations =
+    let
+      mkLocations =
+        p:
+        let
+          loc = lib.getOutput "dev" p + "/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/frama-c";
+        in
+        "frama-c:lib:" + loc + ":frama-c:libexec:" + loc;
+    in
+    lib.concatStringsSep ":" (map mkLocations plugins);
+
+  ocamlPath =
+    lib.makeSearchPathOutput "dev" "lib/ocaml/${ocamlPackages.ocaml.version}/site-lib"
+      plugins;
+in
+runCommandCC "${frama-c.name}-with-plugins"
+  {
+    nativeBuildInputs = [ makeBinaryWrapper ];
+    buildInputs = [
+      frama-c
+      why3WithProvers
+    ]
+    ++ plugins
+    ++ provers;
+  }
+  ''
+    mkdir -p "$out/bin"
+    makeWrapper ${frama-c}/bin/frama-c $out/bin/frama-c \
+      --set WHY3CONFIG ${why3WithProvers}/share/why3/why3.conf \
+      --prefix DUNE_DIR_LOCATIONS : ${duneDirLocations} \
+      --prefix OCAMLPATH : ${ocamlPath}
+  ''
