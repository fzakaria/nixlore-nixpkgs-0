From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cardamum: init at 1.0.0
Date: Thu, 26 Nov 2026 21:11:25 +0000
Message-ID: <593850.patch.536a29864feb@nixpkgs.nixlore.dev>
In-Reply-To: <593850@nixpkgs.nixlore.dev>
References: <593850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593850/commits/536a29864feb7936e140a9c9131dd14399e37ea4
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardamum/package.nix | 113 +++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/ca/cardamum/package.nix

diff --git a/pkgs/by-name/ca/cardamum/package.nix b/pkgs/by-name/ca/cardamum/package.nix
new file mode 100644
index 000000000000..7f469d66de9b
--- /dev/null
+++ b/pkgs/by-name/ca/cardamum/package.nix
@@ -0,0 +1,113 @@
+{
+  aws-lc,
+  buildFeatures ? [ ],
+  buildNoDefaultFeatures ? false,
+  buildPackages,
+  fetchFromGitHub,
+  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installShellFiles,
+  lib,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  sqlite,
+  stdenv,
+  windows,
+}:
+
+let
+  nativeTls = builtins.elem "native-tls" buildFeatures;
+  rustlsAws = builtins.elem "rustls-aws" buildFeatures;
+  pimdir = !buildNoDefaultFeatures || builtins.elem "pimdir" buildFeatures;
+
+  # nixpkgs' mingw sqlite fails its pthread probe and compiles
+  # single-threaded, defining no sqlite3_mutex_* rusqlite links against
+  sqlite' =
+    if stdenv.hostPlatform.isWindows then
+      sqlite.overrideAttrs (old: {
+        buildInputs = (old.buildInputs or [ ]) ++ [ windows.pthreads ];
+      })
+    else
+      sqlite;
+
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  inherit buildNoDefaultFeatures buildFeatures;
+
+  pname = "cardamum";
+  version = "1.0.0";
+  cargoHash = "sha256-19oaNxulVrW6HpdcTHh3YtBPz0FKDkrk3W99F5hWMjU=";
+
+  src = fetchFromGitHub {
+    owner = "pimalaya";
+    repo = "cardamum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e3pDzIFJbx1dDCF3lQjhPJ1cp+7TxlXWZQdpsFE/XVI=";
+  };
+
+  # openssl should not be provided by vendors, not even on windows
+  env.OPENSSL_NO_VENDOR = 1;
+
+  # pkg-config hands the linker libsqlite3 but no rpath, leaving a binary that
+  # cannot find it: not in postInstall, which runs it, nor once installed.
+  env.NIX_LDFLAGS = "-rpath " + lib.getLib sqlite' + "/lib";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs =
+    lib.optional pimdir sqlite' ++ lib.optional nativeTls openssl ++ lib.optional rustlsAws aws-lc;
+
+  # the tests' dev-dependencies link sqlite, whatever the features
+  checkInputs = [ sqlite' ];
+
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/cardamum"
+        else
+          lib.getExe buildPackages.cardamum;
+    in
+    ''
+      mkdir -p $out/share/{completions,man,schemas}
+      install -Dm644 config.sample.toml "$out"/share/doc/cardamum/config.sample.toml
+      ${exe} manual -d "$out"/share/man
+      ${exe} completion -d "$out"/share/completions bash elvish fish powershell zsh
+      ${exe} json-schema -d "$out"/share/schemas
+    ''
+    + lib.optionalString installManPages ''
+      installManPage "$out"/share/man/*
+    ''
+    + lib.optionalString installShellCompletions ''
+      installShellCompletion --cmd cardamum \
+        --bash "$out"/share/completions/cardamum.bash \
+        --fish "$out"/share/completions/cardamum.fish \
+        --zsh "$out"/share/completions/_cardamum
+    '';
+
+  # disable impure integration tests: they bind sockets and spawn processes
+  cargoTestFlags = [ "--bins" ];
+
+  # some unit tests require network, should be fixed for next release
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "CLI to manage contacts";
+    mainProgram = "cardamum";
+    homepage = "https://github.com/pimalaya/cardamum";
+    changelog = "https://github.com/pimalaya/cardamum/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [ soywod ];
+  };
+})
