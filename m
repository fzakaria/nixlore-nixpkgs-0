From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ortie: init at 2.1.0
Date: Tue, 11 Aug 2026 21:16:00 +0000
Message-ID: <551635.patch.df40e64d8773@nixpkgs.nixlore.dev>
In-Reply-To: <551635@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635/commits/df40e64d87732b8d99c8634e829ec7daf8ed5925
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/ortie/package.nix | 118 ++++++++++++++++++++++++++++++
 1 file changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/or/ortie/package.nix

diff --git a/pkgs/by-name/or/ortie/package.nix b/pkgs/by-name/or/ortie/package.nix
new file mode 100644
index 000000000000..cd14514263ba
--- /dev/null
+++ b/pkgs/by-name/or/ortie/package.nix
@@ -0,0 +1,118 @@
+{
+  buildFeatures ? [ ],
+  buildNoDefaultFeatures ? false,
+  buildPackages,
+  dbus,
+  fetchFromGitHub,
+  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installShellFiles,
+  lib,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+
+let
+  nativeTls = builtins.elem "native-tls" buildFeatures;
+  notify = builtins.elem "notify" buildFeatures;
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
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  inherit buildNoDefaultFeatures;
+
+  pname = "ortie";
+  version = "2.1.0";
+  cargoHash = "sha256-ZAW+Coyv1DVmF2HWr7CmFMtQT9hNaS+1koWoZCJ+Wsc=";
+
+  src = fetchFromGitHub {
+    owner = "pimalaya";
+    repo = "ortie";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5KRXPIDYBfF/2fNnrJur8WdfLYvgtJWlTWA7YD8yYWg=";
+  };
+
+  env = {
+    # pkg-config hands the linker libdbus but no rpath, leaving a binary that
+    # cannot find it: not in postInstall, which runs it, nor once installed.
+    NIX_LDFLAGS = lib.optionalString (notify && !stdenv.hostPlatform.isWindows) (
+      "-rpath " + lib.getLib dbus' + "/lib"
+    );
+
+    # openssl should not be provided by vendors, not even on windows
+    OPENSSL_NO_VENDOR = 1;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs =
+    lib.optional nativeTls openssl
+    # dbus is provided by vendors on windows
+    ++ lib.optional (notify && !stdenv.hostPlatform.isWindows) dbus';
+
+  buildFeatures =
+    buildFeatures
+    # dbus is provided by vendors on windows
+    ++ lib.optional (notify && stdenv.hostPlatform.isWindows) "vendored";
+
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/ortie"
+        else
+          lib.getExe buildPackages.ortie;
+    in
+    ''
+      mkdir -p $out/share/{completions,man}
+      ${exe} manuals "$out"/share/man
+      ${exe} completions -d "$out"/share/completions bash elvish fish powershell zsh
+    ''
+    + lib.optionalString installManPages ''
+      installManPage "$out"/share/man/*
+    ''
+    + lib.optionalString installShellCompletions ''
+      installShellCompletion --cmd ortie \
+        --bash "$out"/share/completions/ortie.bash \
+        --fish "$out"/share/completions/ortie.fish \
+        --zsh "$out"/share/completions/_ortie
+    '';
+
+  # disable impure integration tests
+  cargoTestFlags = [ "--bins" ];
+
+  meta = {
+    description = "CLI to manage OAuth 2.0 tokens";
+    mainProgram = "ortie";
+    homepage = "https://github.com/pimalaya/ortie";
+    changelog = "https://github.com/pimalaya/ortie/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [
+      soywod
+      bobberb
+    ];
+  };
+})
