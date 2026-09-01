From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] typescript_7: rename from typescript-go
Date: Tue, 01 Sep 2026 19:10:29 +0000
Message-ID: <558890.patch.fb0d03977c62@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/fb0d03977c62a27dd4259ff55e7ab66045094c43
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 110 ----------------------
 pkgs/by-name/ty/typescript_7/package.nix  | 110 ++++++++++++++++++++++
 pkgs/top-level/aliases.nix                |   1 +
 3 files changed, 111 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/by-name/ty/typescript-go/package.nix
 create mode 100644 pkgs/by-name/ty/typescript_7/package.nix

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
deleted file mode 100644
index 0e2b83625a77..000000000000
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  buildGo126Module,
-  fetchFromGitHub,
-  _experimental-update-script-combinators,
-  versionCheckHook,
-  nix-update-script,
-  writeShellApplication,
-  nix,
-  gnugrep,
-  gnused,
-}:
-
-let
-  buildGoModule = buildGo126Module;
-in
-buildGoModule (finalAttrs: {
-  pname = "typescript-go";
-  version = "7.0.2";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "typescript";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-j1AY4sf/Jb6uwOah35lrYooc7BnSeaZ2NO6Fx1zMj60=";
-  };
-
-  modRoot = "tsc";
-
-  vendorHash = "sha256-q6dMb2ab4uZ3GTrcA7v2JzfmOM+ZzBcJN6gKOpLfM/k=";
-
-  tags = [
-    # Prevent LSP issues. In embed mode, "Go to Definition" fails for built-in types:
-    #   - https://github.com/microsoft/typescript-go/pull/4197
-    #   - https://github.com/microsoft/typescript-go/pull/3840
-    "noembed"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  env.CGO_ENABLED = 0;
-
-  subPackages = [
-    "cmd/tsgo"
-  ];
-
-  # When built with the "noembed" tag, the executable must be under "lib/${pname}/" to resolve its paths.
-  postInstall = ''
-    lib_dir="$out/lib/${finalAttrs.pname}"
-    mkdir -p "$lib_dir"
-    cp -r internal/bundled/libs/. "$lib_dir"
-
-    mv "$out/bin/tsgo" "$lib_dir/tsc"
-
-    ln -s "$lib_dir/tsc" "$out/bin/tsc"
-    ln -s "$lib_dir/tsc" "$out/bin/tsgo"
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  passthru = {
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script {
-        extraArgs = [
-          "--use-github-releases"
-          "--version-regex=^v([\\d.]+)$"
-          "--src-only"
-        ];
-      })
-
-      (lib.getExe (writeShellApplication {
-        name = "typescript-go-go-version-updater";
-        runtimeInputs = [
-          nix
-          gnugrep
-          gnused
-        ];
-        text = ''
-          new_src="$(nix-build --attr 'pkgs.typescript-go.src' --no-out-link)"
-          new_go_major_minor="$(grep --only-matching --perl-regexp '^go \K([0-9]+\.[0-9]+)' "$new_src/tsc/go.mod")"
-          sed -i -E "s/buildGo[0-9]+Module/buildGo''${new_go_major_minor//./}Module/g" '${toString ./package.nix}'
-        '';
-      }))
-
-      # Update vendorHash
-      (nix-update-script {
-        extraArgs = [ "--version=skip" ];
-      })
-    ];
-  };
-
-  meta = {
-    description = "Go implementation of TypeScript";
-    homepage = "https://github.com/microsoft/typescript";
-    changelog = "https://github.com/microsoft/typescript/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      kachick
-    ];
-    mainProgram = "tsc";
-  };
-})
diff --git a/pkgs/by-name/ty/typescript_7/package.nix b/pkgs/by-name/ty/typescript_7/package.nix
new file mode 100644
index 000000000000..40e88778c44d
--- /dev/null
+++ b/pkgs/by-name/ty/typescript_7/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  buildGo126Module,
+  fetchFromGitHub,
+  _experimental-update-script-combinators,
+  versionCheckHook,
+  nix-update-script,
+  writeShellApplication,
+  nix,
+  gnugrep,
+  gnused,
+}:
+
+let
+  buildGoModule = buildGo126Module;
+in
+buildGoModule (finalAttrs: {
+  pname = "typescript";
+  version = "7.0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "typescript";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j1AY4sf/Jb6uwOah35lrYooc7BnSeaZ2NO6Fx1zMj60=";
+  };
+
+  modRoot = "tsc";
+
+  vendorHash = "sha256-q6dMb2ab4uZ3GTrcA7v2JzfmOM+ZzBcJN6gKOpLfM/k=";
+
+  tags = [
+    # Prevent LSP issues. In embed mode, "Go to Definition" fails for built-in types:
+    #   - https://github.com/microsoft/typescript-go/pull/4197
+    #   - https://github.com/microsoft/typescript-go/pull/3840
+    "noembed"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  subPackages = [
+    "cmd/tsgo"
+  ];
+
+  # When built with the "noembed" tag, the executable must be under "lib/${pname}/" to resolve its paths.
+  postInstall = ''
+    lib_dir="$out/lib/${finalAttrs.pname}"
+    mkdir -p "$lib_dir"
+    cp -r internal/bundled/libs/. "$lib_dir"
+
+    mv "$out/bin/tsgo" "$lib_dir/tsc"
+
+    ln -s "$lib_dir/tsc" "$out/bin/tsc"
+    ln -s "$lib_dir/tsc" "$out/bin/tsgo"
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        extraArgs = [
+          "--use-github-releases"
+          "--version-regex=^v(7\\.[\\d.]+)$"
+          "--src-only"
+        ];
+      })
+
+      (lib.getExe (writeShellApplication {
+        name = "typescript-go-version-updater";
+        runtimeInputs = [
+          nix
+          gnugrep
+          gnused
+        ];
+        text = ''
+          new_src="$(nix-build --attr 'pkgs.typescript_7.src' --no-out-link)"
+          new_go_major_minor="$(grep --only-matching --perl-regexp '^go \K([0-9]+\.[0-9]+)' "$new_src/tsc/go.mod")"
+          sed -i -E "s/buildGo[0-9]+Module/buildGo''${new_go_major_minor//./}Module/g" '${toString ./package.nix}'
+        '';
+      }))
+
+      # Update vendorHash
+      (nix-update-script {
+        extraArgs = [ "--version=skip" ];
+      })
+    ];
+  };
+
+  meta = {
+    description = "Superset of JavaScript that compiles to clean JavaScript output";
+    homepage = "https://www.typescriptlang.org/";
+    changelog = "https://github.com/microsoft/TypeScript/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "tsc";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 90369d595043..d19783d1c385 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2548,6 +2548,7 @@ mapAliases {
   trust-dns = throw "'trust-dns' has been renamed to/replaced by 'hickory-dns'"; # Converted to throw 2025-10-27
   tvbrowser-bin = throw "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'"; # Converted to throw 2025-10-27
   twitterBootstrap = warnAlias "'twitterBootstrap' has been renamed to 'twitter-bootstrap'"; # Added 2026-02-12
+  typescript-go = lib.warnOnInstantiate "'typescript-go' has been renamed to 'typescript'" typescript; # Added 2026-09-02
   typodermic-free-fonts = throw "'typodermic-free-fonts' has been removed as it is unmaintained in nixpkgs, and the src is prone to breakage."; # Added 2026-05-07
   typodermic-public-domain = throw "'typodermic-public-domain' has been removed as it is unmaintained in nixpkgs, and the src is prone to breakage."; # Added 2026-05-07
   typst-fmt = throw "'typst-fmt' has been renamed to/replaced by 'typstfmt'"; # Converted to throw 2025-10-27
