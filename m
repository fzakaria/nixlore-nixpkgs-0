From: "Myxogastria0808" <r.rstudio.c@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 02 May 2026 10:44:45 +0000
Message-ID: <515825.patch.faf8f7063a91@nixpkgs.nixlore.dev>
In-Reply-To: <515825@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825/commits/faf8f7063a91e7960e635823e493675338e6b3f8
X-GitHub-Login: Myxogastria0808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |  2 +
 .../elm/packages/elm-watch/default.nix        | 57 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/compilers/elm/packages/elm-watch/default.nix

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 9c07aa4261de..5daac321b1ab 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -61,6 +61,8 @@ lib.makeScope pkgs.newScope (
 
       elm-verify-examples = callPackage ./packages/elm-verify-examples { };
 
+      elm-watch = callPackage ./packages/elm-watch { };
+
       elm-xref = callPackage ./packages/elm-xref { };
 
       lamdera = callPackage ./packages/lamdera { };
diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
new file mode 100644
index 000000000000..a3509b89192d
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nodejs,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "elm-watch";
+  version = "1.2.6";
+
+  inherit nodejs;
+
+  src = fetchFromGitHub {
+    owner = "lydell";
+    repo = "elm-watch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qfKXbONIqlfv9joAMhAxGMinfHaZvKEz2FL6YFl7OSI=";
+    fetchSubmodules = true;
+  };
+
+  npmDepsHash = "sha256-ae4bUl5/GGAtYR7cc8om3C4/XjCUe8v3sWpIhIXBGV8=";
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  dontNpmInstall = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    local moduleDir="$out/lib/node_modules/elm-watch"
+    mkdir -p "$moduleDir"
+
+    npm prune --omit=dev --ignore-scripts --no-save
+    cp -r build/. "$moduleDir/"
+    cp -r node_modules "$moduleDir/"
+
+    mkdir -p "$out/bin"
+    makeWrapper ${nodejs}/bin/node "$out/bin/elm-watch" \
+      --add-flags "$moduleDir/index.js"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "`elm make` in watch mode. Fast and reliable";
+    homepage = "https://github.com/lydell/elm-watch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Myxogastria0808 ];
+    mainProgram = "elm-watch";
+  };
+})
