From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comodoro: 0.1.2 -> 1.0.0
Date: Wed, 11 Feb 2026 20:37:03 +0000
Message-ID: <489528.patch.b1c4304dfef3@nixpkgs.nixlore.dev>
In-Reply-To: <489528@nixpkgs.nixlore.dev>
References: <489528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489528/commits/b1c4304dfef3cb15318f915e7afdba1392e14c4e
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md |   2 +
 pkgs/by-name/co/comodoro/package.nix | 112 +++++++++++++++++++--------
 2 files changed, 83 insertions(+), 31 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index a8c61bdc13ef..42354d782155 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -98,6 +98,8 @@
   Some notable new features include channel collaboration and video player redesign with a new theme.
   For details on how to upgrade, see the `IMPORTANT NOTES` section of the [v8.0.0 CHANGELOG entry](https://docs.joinpeertube.org/CHANGELOG#v8-0-0).
 
+- `comodoro` has been updated from `0.1.2` to `1.0.0`, introducing few breaking changes. Check out the [release note](https://github.com/pimalaya/comodoro/releases/tag/v1.0.0) for more details.
+
 - `python3Packages.gradio` has been updated to version 6. See upstream's migration guide at https://www.gradio.app/main/guides/gradio-6-migration-guide.
 
 - `vicinae` has been updated to v0.17. Version 0.17 contains a complete overhaul of the configuration system. For update instructions, see the [release notes for v0.17.0](https://github.com/vicinaehq/vicinae/releases/tag/v0.17.0) and the [upstream configuration documentation](https://docs.vicinae.com/config).
diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
index 0faa8a3a2192..34a76c461adb 100644
--- a/pkgs/by-name/co/comodoro/package.nix
+++ b/pkgs/by-name/co/comodoro/package.nix
@@ -1,55 +1,105 @@
 {
+  buildFeatures ? [ ],
+  buildNoDefaultFeatures ? false,
+  buildPackages,
+  dbus,
+  fetchFromGitHub,
+  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installShellFiles,
   lib,
+  pkg-config,
   rustPlatform,
-  fetchFromGitHub,
   stdenv,
-  installShellFiles,
-  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  withTcp ? true,
-}:
+  ...
+}@args:
+
+let
+  version = "1.0.0";
+  hash = "sha256-EF7eDNc4HFGZZw+f2RZ9LhPOcgKbuPq2Ckc0R+sC9pU=";
+  cargoHash = "sha256-u4n4wGhb7BasEEM1C//As8K0eOp1GCVJWhCkqR9Z+II=";
+
+  inherit (stdenv.hostPlatform)
+    isLinux
+    isWindows
+    isx86_64
+    isAarch64
+    ;
+
+  emulator = stdenv.hostPlatform.emulator buildPackages;
+  exe = stdenv.hostPlatform.extensions.executable;
+
+  # TODO: remove warning for the next release
+  buildDeprecatedFeature = lib.warnIf (args ? withTcp) "withTcp is no longer needed, remove it" true;
+  # notify feature is part of default cargo features
+  hasNotifyFeature = !buildNoDefaultFeatures || builtins.elem "notify" buildFeatures;
+
+  dbus' = dbus.overrideAttrs (old: {
+    env = (old.env or { }) // {
+      NIX_CFLAGS_COMPILE =
+        (old.env.NIX_CFLAGS_COMPILE or "")
+        # required for D-Bus on Linux AArch64
+        + lib.optionalString (isLinux && isAarch64) " -mno-outline-atomics";
+    };
+  });
+
+in
+rustPlatform.buildRustPackage {
+  inherit cargoHash version buildNoDefaultFeatures;
 
-rustPlatform.buildRustPackage (finalAttrs: {
   pname = "comodoro";
-  version = "0.1.2";
 
   src = fetchFromGitHub {
-    owner = "soywod";
+    inherit hash;
+    owner = "pimalaya";
     repo = "comodoro";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-FnNNJ6WHR8KCsW+1hPIYddxQlUvpPc+SRbaxAcdVEUk=";
+    rev = "v${version}";
   };
 
-  cargoHash = "sha256-2Drty/dj9HCG86rPt4RgexU83vKMnGFETbOT11Puy/0=";
+  nativeBuildInputs =
+    [ ]
+    ++ lib.optional hasNotifyFeature pkg-config
+    ++ lib.optional (installManPages || installShellCompletions) installShellFiles;
+
+  buildInputs =
+    # D-Bus is provided by vendors on Windows
+    lib.optional (hasNotifyFeature && !isWindows) dbus';
 
-  nativeBuildInputs = lib.optional (installManPages || installShellCompletions) installShellFiles;
+  buildFeatures =
+    [ ]
+    ++ buildFeatures
+    ++ lib.optional buildDeprecatedFeature ""
+    # D-Bus is provided by vendors on Windows
+    ++ lib.optional (hasNotifyFeature && isWindows) "vendored";
 
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "hook-command"
-    "hook-notify"
-  ]
-  ++ lib.optional withTcp "tcp";
+  doCheck = false;
 
   postInstall =
-    lib.optionalString installManPages ''
-      mkdir -p $out/man
-      $out/bin/comodoro man $out/man
-      installManPage $out/man/*
+    lib.optionalString (lib.hasInfix "wine" emulator) ''
+      export WINEPREFIX="''${WINEPREFIX:-$(mktemp -d)}"
+      mkdir -p $WINEPREFIX
+    ''
+    + ''
+      mkdir -p $out/share/{completions,man}
+      ${emulator} "$out"/bin/comodoro${exe} manuals "$out"/share/man
+      ${emulator} "$out"/bin/comodoro${exe} completions -d "$out"/share/completions bash elvish fish powershell zsh
+    ''
+    + lib.optionalString installManPages ''
+      installManPage "$out"/share/man/*
     ''
     + lib.optionalString installShellCompletions ''
       installShellCompletion --cmd comodoro \
-        --bash <($out/bin/comodoro completion bash) \
-        --fish <($out/bin/comodoro completion fish) \
-        --zsh <($out/bin/comodoro completion zsh)
+        --bash "$out"/share/completions/comodoro.bash \
+        --fish "$out"/share/completions/comodoro.fish \
+        --zsh "$out"/share/completions/_comodoro
     '';
 
   meta = {
-    description = "CLI to manage your time";
+    description = "CLI to manage timers";
+    mainProgram = "comodoro";
     homepage = "https://github.com/pimalaya/comodoro";
-    changelog = "https://github.com/soywod/comodoro/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    changelog = "https://github.com/pimalaya/comodoro/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ soywod ];
-    mainProgram = "comodoro";
   };
-})
+}
