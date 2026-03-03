From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] evil-helix: use wrapped helix tree-sitter grammars built from source
Date: Tue, 03 Mar 2026 15:50:20 +0000
Message-ID: <496253.patch.cef3d0e22f8d@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253/commits/cef3d0e22f8d7b12a194be6fd7b939466896aa72
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-helix/package.nix | 92 +++++++++++++++-----------
 1 file changed, 53 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix
index 1a4f783bc4d4..176480be9723 100644
--- a/pkgs/by-name/ev/evil-helix/package.nix
+++ b/pkgs/by-name/ev/evil-helix/package.nix
@@ -5,44 +5,58 @@
   installShellFiles,
   nix-update-script,
   rustPlatform,
+  runCommand,
+  makeBinaryWrapper,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "evil-helix";
-  version = "20250915";
-
-  src = fetchFromGitHub {
-    owner = "usagi-flow";
-    repo = "evil-helix";
-    tag = "release-${finalAttrs.version}";
-    hash = "sha256-6kqKTZNS1RZwfxcFoa2uC7fUKcQ+KhT5KXusyCt59YQ=";
-  };
-
-  cargoHash = "sha256-Mf0nrgMk1MlZkSyUN6mlM5lmTcrOHn3xBNzmVGtApEU=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  env = {
-    # disable fetching and building of tree-sitter grammars in the helix-term build.rs
-    HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
-    HELIX_DEFAULT_RUNTIME = helix.runtime;
-  };
-
-  postInstall = ''
-    mkdir -p $out/lib
-    installShellCompletion contrib/completion/hx.{bash,fish,zsh}
-    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
-    cp contrib/Helix.desktop $out/share/applications
-    cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Post-modern modal text editor, with vim keybindings";
-    homepage = "https://github.com/usagi-flow/evil-helix";
-    license = lib.licenses.mpl20;
-    mainProgram = "hx";
-    maintainers = with lib.maintainers; [ thiagokokada ];
-  };
-})
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    defaultRuntimeDir = runCommand "evil-helix-default-runtime" { } ''
+      cp -r --no-preserve=mode ${finalAttrs.src}/runtime $out
+      rm -rf $out/grammars $out/queries
+    '';
+  in
+  {
+    pname = "evil-helix";
+    version = "20250915";
+
+    src = fetchFromGitHub {
+      owner = "usagi-flow";
+      repo = "evil-helix";
+      tag = "release-${finalAttrs.version}";
+      hash = "sha256-6kqKTZNS1RZwfxcFoa2uC7fUKcQ+KhT5KXusyCt59YQ=";
+    };
+
+    cargoHash = "sha256-Mf0nrgMk1MlZkSyUN6mlM5lmTcrOHn3xBNzmVGtApEU=";
+
+    nativeBuildInputs = [
+      installShellFiles
+      makeBinaryWrapper
+    ];
+
+    env = {
+      # disable fetching and building of tree-sitter grammars in the helix-term build.rs
+      HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
+      HELIX_DEFAULT_RUNTIME = defaultRuntimeDir;
+    };
+
+    postInstall = ''
+      installShellCompletion contrib/completion/hx.{bash,fish,zsh}
+      mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
+      cp contrib/Helix.desktop $out/share/applications
+      cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
+      wrapProgram $out/bin/hx --set HELIX_RUNTIME ${helix.runtime}
+    '';
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Post-modern modal text editor, with vim keybindings";
+      homepage = "https://github.com/usagi-flow/evil-helix";
+      license = lib.licenses.mpl20;
+      mainProgram = "hx";
+      maintainers = with lib.maintainers; [ thiagokokada ];
+    };
+  }
+)
