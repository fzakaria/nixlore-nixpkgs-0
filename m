From: "Myxogastria0808" <r.rstudio.c@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] elmPackages.elm-watch: init at 1.2.6
Date: Wed, 18 Mar 2026 06:52:28 +0000
Message-ID: <500939.patch.67e8e841be4e@nixpkgs.nixlore.dev>
In-Reply-To: <500939@nixpkgs.nixlore.dev>
References: <500939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500939/commits/67e8e841be4e9a3c8c698977dcaf97e3fe7d0174
X-GitHub-Login: Myxogastria0808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |  2 +
 .../elm/packages/elm-watch/default.nix        | 55 +++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/compilers/elm/packages/elm-watch/default.nix

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 158dd1e16563..89bc4907fb32 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -66,6 +66,8 @@ lib.makeScope pkgs.newScope (
 
       elm-verify-examples = callPackage ./packages/elm-verify-examples { };
 
+      elm-watch = callPackage ./packages/elm-watch { };
+
       elm-xref = callPackage ./packages/elm-xref { };
 
       lamdera = callPackage ./packages/lamdera { };
diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
new file mode 100644
index 000000000000..ad4c5583dd46
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
@@ -0,0 +1,55 @@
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
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "elm-watch";
+    platforms = lib.platforms.all;
+  };
+})
