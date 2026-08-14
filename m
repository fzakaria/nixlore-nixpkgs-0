From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comodoro: 0.1.2 -> 2.0.0
Date: Fri, 14 Aug 2026 21:51:03 +0000
Message-ID: <552802.patch.b42206bb3e74@nixpkgs.nixlore.dev>
In-Reply-To: <552802@nixpkgs.nixlore.dev>
References: <552802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552802/commits/b42206bb3e74bd7876e6f16c4ea57ac015611acb
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md |   2 +
 pkgs/by-name/co/comodoro/package.nix | 114 ++++++++++++++++++++-------
 2 files changed, 89 insertions(+), 27 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ca55c9aecfd4..c53ef221c96a 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -132,6 +132,8 @@
 - `proton-cli` has been updated from `2.2.3` to `3.4.0`, and installs its command as `proton`, with `proton-cli` kept beside it as a symlink.
   `3.0.0` reworked the command line - `--output` is now the response format, secrets are no longer accepted as flag values, and several subcommands moved - so scripts need a review against the [upstream changelog](https://github.com/roman-16/proton-cli/blob/main/CHANGELOG.md).
 
+- `comodoro` has been updated from 0.1.2 to 2.0.0, which brings the breaking changes of both major releases; see the [upstream changelog](https://github.com/pimalaya/comodoro/blob/v2.0.0/CHANGELOG.md).
+
 - `tengine` has been removed as it has seen seriously delayed responses to security vulnerabilities.
 
 - `jellyfin` has been upgraded to major version 12, which contains breaking changes. See the [upstream blog post](https://jellyfin.org/posts/jellyfin-release-12.0) for more information on how to safely upgrade.
diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
index 802113dd12ff..9e946a35593c 100644
--- a/pkgs/by-name/co/comodoro/package.nix
+++ b/pkgs/by-name/co/comodoro/package.nix
@@ -1,55 +1,115 @@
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
+  withTcp ? null,
 }:
 
+let
+  notify = !buildNoDefaultFeatures || builtins.elem "notify" buildFeatures;
+
+  buildFeatures' = lib.warnIf (
+    withTcp != null
+  ) "comodoro withTcp is obsolete: TCP is always available since v2" buildFeatures;
+
+  # dbus calls libgcc outline atomics that the static aarch64 link cannot
+  # resolve (__aarch64_ldset4_sync & co), so inline them instead.
+  dbus' =
+    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64 then
+      dbus.overrideAttrs (old: {
+        env = (old.env or { }) // {
+          NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "") + " -mno-outline-atomics";
+        };
+      })
+    else
+      dbus;
+
+in
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  inherit buildNoDefaultFeatures;
+
   pname = "comodoro";
-  version = "0.1.2";
+  version = "2.0.0";
+  cargoHash = "sha256-GA1Snf7EEM5ue6HE1QquW0xXu/qwdhQITqBDjOP9+zk=";
 
   src = fetchFromGitHub {
     owner = "pimalaya";
     repo = "comodoro";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-FnNNJ6WHR8KCsW+1hPIYddxQlUvpPc+SRbaxAcdVEUk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W/ZTgQ7JsVOjkbK8JjoTf154v5RTnQZ5d6AAlL/RTNs=";
   };
 
-  cargoHash = "sha256-2Drty/dj9HCG86rPt4RgexU83vKMnGFETbOT11Puy/0=";
+  # pkg-config hands the linker libdbus but no rpath, leaving a binary that
+  # cannot find it: not in postInstall, which runs it, nor once installed.
+  env.NIX_LDFLAGS = lib.optionalString (notify && !stdenv.hostPlatform.isWindows) (
+    "-rpath " + lib.getLib dbus' + "/lib"
+  );
 
-  nativeBuildInputs = lib.optional (installManPages || installShellCompletions) installShellFiles;
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
 
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "hook-command"
-    "hook-notify"
-  ]
-  ++ lib.optional withTcp "tcp";
+  # dbus is provided by vendors on windows
+  buildInputs = lib.optional (notify && !stdenv.hostPlatform.isWindows) dbus';
+
+  buildFeatures =
+    buildFeatures'
+    # dbus is provided by vendors on windows
+    ++ lib.optional (notify && stdenv.hostPlatform.isWindows) "vendored";
 
   postInstall =
-    lib.optionalString installManPages ''
-      mkdir -p $out/man
-      $out/bin/comodoro man $out/man
-      installManPage $out/man/*
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/comodoro"
+        else
+          lib.getExe buildPackages.comodoro;
+    in
+    ''
+      mkdir -p $out/share/{completions,man,schemas}
+      ${exe} completion -d "$out"/share/completions bash elvish fish powershell zsh
+      ${exe} manual "$out"/share/man
+      ${exe} json-schema "$out"/share/schemas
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
 
+  # disable impure integration tests: they bind sockets and spawn processes
+  cargoTestFlags = [
+    "--bins"
+    "--lib"
+  ];
+
   meta = {
-    description = "CLI to manage your time";
+    description = "CLI to manage timers";
+    mainProgram = "comodoro";
     homepage = "https://github.com/pimalaya/comodoro";
-    changelog = "https://github.com/pimalaya/comodoro/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    changelog = "https://github.com/pimalaya/comodoro/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [ soywod ];
-    mainProgram = "comodoro";
   };
 })
