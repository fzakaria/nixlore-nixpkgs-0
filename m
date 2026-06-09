From: "Ra77a3l3-jar" <raffaelemeo77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steelix: refactor to wrap helix, fix missing themes and grammars
Date: Tue, 09 Jun 2026 09:13:56 +0000
Message-ID: <529840.patch.e1afb7b8be37@nixpkgs.nixlore.dev>
In-Reply-To: <529840@nixpkgs.nixlore.dev>
References: <529840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529840/commits/e1afb7b8be37a26d91d8d6d30b3760d44b066db5
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 136 ++++++++++++++--------------
 1 file changed, 68 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 872fa14bf980..25dbb27ffcca 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -1,80 +1,80 @@
 {
+  rustPlatform,
   fetchFromGitHub,
   fetchpatch,
-  helix,
-  installShellFiles,
   lib,
-  rustPlatform,
-  makeBinaryWrapper,
+  helix,
+  helix-unwrapped,
 }:
+let
+  steelix-unwrapped = helix-unwrapped.overrideAttrs (
+    finalAttrs: _: {
+      pname = "steelix-unwrapped";
+      version = "0-unstable-2026-05-21";
 
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "steelix";
-  version = "0-unstable-2026-05-21";
-
-  src = fetchFromGitHub {
-    owner = "mattwparas";
-    repo = "helix";
-    rev = "4d86612df48447088ef4190bf503fd54a7562aa9";
-    hash = "sha256-qAUODNxHM9K6CrRCFgfBcbqzRd+YHiWn9fEfmIzrohA=";
-  };
-
-  # This fork is built from Helix master, whose loader expects tree-sitter
-  # grammars with the platform-native extension (`.dylib` on Darwin) since
-  # helix-editor/helix#14982. We reuse the grammars from `helix.runtime`, built
-  # from the last Helix *release*, which still names them `.so` on Darwin, so
-  # revert that commit to make the loader look for `.so`. Remove once a Helix
-  # release ships #14982 and nixpkgs' grammars switch to `.dylib`.
-  patches = [
-    (fetchpatch {
-      name = "revert-dylib-grammar-extension.patch";
-      url = "https://github.com/helix-editor/helix/commit/430914b298a32653ab1847fdfdf2177a002be04c.patch";
-      revert = true;
-      hash = "sha256-4KUFppkso4/XwNU+mGIgLvl+mJXHZWkmaguYMy8oTyI=";
-    })
-  ];
-
-  cargoHash = "sha256-6bu8sIM4So3AbnHHYbh8uu+rEB4IjMQjDgh7/AkLQs0=";
+      src = fetchFromGitHub {
+        owner = "mattwparas";
+        repo = "helix";
+        rev = "4d86612df48447088ef4190bf503fd54a7562aa9";
+        hash = "sha256-qAUODNxHM9K6CrRCFgfBcbqzRd+YHiWn9fEfmIzrohA=";
+      };
 
-  nativeBuildInputs = [
-    installShellFiles
-    makeBinaryWrapper
-  ];
+      cargoDeps = rustPlatform.fetchCargoVendor {
+        inherit (finalAttrs) src pname version;
+        hash = "sha256-6bu8sIM4So3AbnHHYbh8uu+rEB4IjMQjDgh7/AkLQs0=";
+      };
 
-  cargoBuildFlags = [
-    "--package"
-    "helix-term"
-    "--features"
-    "steel,git"
-  ];
+      cargoBuildFlags = [
+        "--package"
+        "helix-term"
+        "--features"
+        "steel,git"
+      ];
 
-  env = {
-    HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
-    HELIX_DEFAULT_RUNTIME = helix.runtime;
-  };
+      # This fork is built from Helix master, whose loader expects tree-sitter
+      # grammars with the platform-native extension (`.dylib` on Darwin) since
+      # helix-editor/helix#14982. We reuse the grammars from `helix.runtime`, built
+      # from the last Helix *release*, which still names them `.so` on Darwin, so
+      # revert that commit to make the loader look for `.so`. Remove once a Helix
+      # release ships #14982 and nixpkgs' grammars switch to `.dylib`.
+      patches = [
+        (fetchpatch {
+          name = "revert-dylib-grammar-extension.patch";
+          url = "https://github.com/helix-editor/helix/commit/430914b298a32653ab1847fdfdf2177a002be04c.patch";
+          revert = true;
+          hash = "sha256-4KUFppkso4/XwNU+mGIgLvl+mJXHZWkmaguYMy8oTyI=";
+        })
+      ];
 
-  postInstall = ''
-    installShellCompletion contrib/completion/hx.{bash,fish,zsh}
-    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
-    cp contrib/Helix.desktop $out/share/applications
-    cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
-    wrapProgram $out/bin/hx --set HELIX_RUNTIME "${helix.runtime}"
-  '';
+      doInstallCheck = false;
+    }
+  );
+in
+(helix.override {
+  helix-unwrapped = steelix-unwrapped;
+}).overrideAttrs
+  (
+    _: previousAttrs: {
+      pname = "steelix";
+      strictDeps = true;
 
-  passthru.updateScript = ./update.sh;
+      meta = previousAttrs.meta // {
+        description = "Helix editor with Steel (Scheme) scripting support";
+        longDescription = ''
+          Steelix is a fork of the Helix editor with Steel (Scheme) scripting support.
+        '';
+        homepage = "https://github.com/mattwparas/helix";
+        changelog = "https://github.com/mattwparas/helix/blob/${steelix-unwrapped.src.rev}/CHANGELOG.md";
+        license = lib.licenses.mpl20;
+        mainProgram = "hx";
+        maintainers = with lib.maintainers; [
+          aciceri
+          Ra77a3l3-jar
+        ];
+      };
 
-  meta = {
-    description = "Helix editor with Steel (Scheme) scripting support";
-    longDescription = ''
-      Steelix is a fork of the Helix editor with Steel (Scheme) scripting support.
-    '';
-    homepage = "https://github.com/mattwparas/helix";
-    changelog = "https://github.com/mattwparas/helix/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.mpl20;
-    mainProgram = "hx";
-    maintainers = with lib.maintainers; [
-      aciceri
-      Ra77a3l3-jar
-    ];
-  };
-})
+      passthru = previousAttrs.passthru // {
+        updateScript = ./update.sh;
+      };
+    }
+  )
