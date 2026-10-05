From: "0xgsvs" <venkat.subrahmanyam.34@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spl-token-cli: init at 5.6.1
Date: Mon, 05 Oct 2026 01:14:28 +0000
Message-ID: <570342.patch.d37702b41f24@nixpkgs.nixlore.dev>
In-Reply-To: <570342@nixpkgs.nixlore.dev>
References: <570342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570342/commits/d37702b41f2499c41e77704404025a40bcc10619
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sp/spl-token-cli/package-versions.nix     | 93 +++++++++++++++++++
 pkgs/by-name/sp/spl-token-cli/package.nix     |  6 ++
 pkgs/top-level/all-packages.nix               |  4 +
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/sp/spl-token-cli/package-versions.nix
 create mode 100644 pkgs/by-name/sp/spl-token-cli/package.nix

diff --git a/pkgs/by-name/sp/spl-token-cli/package-versions.nix b/pkgs/by-name/sp/spl-token-cli/package-versions.nix
new file mode 100644
index 000000000000..0f9e3d42fcbe
--- /dev/null
+++ b/pkgs/by-name/sp/spl-token-cli/package-versions.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchCrate,
+  rustPlatform,
+  darwin,
+  udev,
+  protobuf,
+  pkg-config,
+  openssl,
+  clang,
+  libclang,
+  libusb1,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+let
+  mkSplTokenCli =
+    {
+      version,
+      hash,
+      cargoHash,
+    }:
+    rustPlatform.buildRustPackage (finalAttrs: {
+      pname = "spl-token-cli";
+      inherit version;
+
+      src = fetchCrate {
+        pname = "spl-token-cli";
+        inherit version;
+        inherit hash;
+      };
+
+      inherit cargoHash;
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      nativeBuildInputs = [
+        protobuf
+        pkg-config
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
+
+      buildInputs = [
+        openssl
+        clang
+        libclang
+        libusb1
+        rustPlatform.bindgenHook
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
+
+      env = {
+        # Do not fail on lints introduced by newer rustc.
+        RUSTFLAGS = "--cap-lints warn";
+        OPENSSL_NO_VENDOR = 1;
+      };
+
+      # The tests spin up a local RPC / need network access and assets that only
+      # exist in the upstream workspace.
+      doCheck = false;
+
+      doInstallCheck = true;
+      nativeInstallCheckInputs = [ versionCheckHook ];
+      versionCheckProgram = "${placeholder "out"}/bin/spl-token";
+
+      meta = {
+        description = "Command-line utility for the SPL Token program";
+        homepage = "https://github.com/solana-program/token-2022";
+        changelog = "https://github.com/solana-program/token-2022/releases";
+        license = lib.licenses.asl20;
+        mainProgram = "spl-token";
+        maintainers = with lib.maintainers; [ _0xgsvs ];
+        platforms = lib.platforms.unix;
+      };
+
+      passthru.updateScript = nix-update-script { };
+    });
+in
+{
+  spl-token-cli_56 = mkSplTokenCli {
+    version = "5.6.1";
+    hash = "sha256-nlbnDTEAUBpY1oz5kqEBpvt0WFA9qmzmokBOftf1qVk=";
+    cargoHash = "sha256-fH5AgpMtnOKuB0jf5tiXDAeWBL+JcA7KJ8xjYGd1bek=";
+  };
+
+  spl-token-cli_latest = mkSplTokenCli {
+    version = "5.6.1";
+    hash = "sha256-nlbnDTEAUBpY1oz5kqEBpvt0WFA9qmzmokBOftf1qVk=";
+    cargoHash = "sha256-fH5AgpMtnOKuB0jf5tiXDAeWBL+JcA7KJ8xjYGd1bek=";
+  };
+}
diff --git a/pkgs/by-name/sp/spl-token-cli/package.nix b/pkgs/by-name/sp/spl-token-cli/package.nix
new file mode 100644
index 000000000000..6324b3d89f26
--- /dev/null
+++ b/pkgs/by-name/sp/spl-token-cli/package.nix
@@ -0,0 +1,6 @@
+{
+  callPackage,
+}:
+# pinned by agave v4.1+ are provided; the newest is exposed by name so that
+# `pkgs.spl-token-cli` points at it.
+(callPackage ./package-versions.nix { }).spl-token-cli_latest
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd92e3ce8c22..e8054b71d215 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1938,6 +1938,10 @@ with pkgs;
     cargo-build-sbf_44
     ;
 
+  inherit (callPackages ../by-name/sp/spl-token-cli/package-versions.nix { })
+    spl-token-cli_56
+    ;
+
   uusi = haskell.lib.compose.justStaticExecutables haskellPackages.uusi;
 
   uutils-coreutils-noprefix = uutils-coreutils.override { prefix = null; };
