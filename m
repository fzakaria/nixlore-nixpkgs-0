From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sentry-cli: uh oh
Date: Fri, 03 Oct 2025 19:10:07 +0000
Message-ID: <448301.patch.b5d9e0d0f36d@nixpkgs.nixlore.dev>
In-Reply-To: <448301@nixpkgs.nixlore.dev>
References: <448301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448301/commits/b5d9e0d0f36deb4fd483990af94926639774f3ba
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 105 ++++++++++++++++---------
 1 file changed, 68 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 236c3873795d..8067e84f598a 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -6,43 +6,74 @@
   openssl,
   pkg-config,
   stdenv,
+  swift,
+  swiftpm,
+  writeShellScriptBin,
+  darwin,
 }:
-rustPlatform.buildRustPackage rec {
-  pname = "sentry-cli";
-  version = "2.55.0";
-
-  src = fetchFromGitHub {
-    owner = "getsentry";
-    repo = "sentry-cli";
-    rev = version;
-    hash = "sha256-QOYk/WT/4rOjNMU4h22+Lbl9X6Ezw1oBE5yVZZwLNo4=";
-  };
-  doCheck = false;
-
-  # Needed to get openssl-sys to use pkgconfig.
-  OPENSSL_NO_VENDOR = 1;
-
-  buildInputs = [ openssl ];
-  nativeBuildInputs = [
-    installShellFiles
-    pkg-config
-  ];
-
-  cargoHash = "sha256-8OIBIMlR0XAhJrYNd0gtBhApuZF6r2+7iHrATQdMfr0=";
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd sentry-cli \
-        --bash <($out/bin/sentry-cli completions bash) \
-        --fish <($out/bin/sentry-cli completions fish) \
-        --zsh <($out/bin/sentry-cli completions zsh)
+let
+  # TODO: This should probably be in the `darwin` package set.
+  xcode-select = writeShellScriptBin "xcode-select" ''
+    echo ${darwin.xcode}/Contents/Developer
   '';
+in
+rustPlatform.buildRustPackage (
+   rec {
+    pname = "sentry-cli";
+    version = "2.55.0";
 
-  meta = {
-    homepage = "https://docs.sentry.io/cli/";
-    license = lib.licenses.bsd3;
-    description = "Command line utility to work with Sentry";
-    mainProgram = "sentry-cli";
-    changelog = "https://github.com/getsentry/sentry-cli/raw/${version}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [ rizary ];
-  };
-}
+    src = fetchFromGitHub {
+      owner = "getsentry";
+      repo = "sentry-cli";
+      rev = version;
+      hash = "sha256-QOYk/WT/4rOjNMU4h22+Lbl9X6Ezw1oBE5yVZZwLNo4=";
+    };
+    doCheck = false;
+
+    # `build.rs` wants to run a Swift build 😩
+    postPatch = lib.optionalString stdenv.isDarwin ''
+      substituteInPlace \
+        apple-catalog-parsing/native/swift/AssetCatalogParser/Package.swift \
+        --replace-fail "// swift-tools-version: 5.10" \
+                       "// swift-tools-version: 5.8"
+
+    '';
+
+    # Needed to get openssl-sys to use pkgconfig.
+    OPENSSL_NO_VENDOR = 1;
+
+    buildInputs = [ openssl ];
+    nativeBuildInputs = [
+      installShellFiles
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      swift
+      swiftpm
+      xcode-select
+    ];
+
+    cargoHash = "sha256-8OIBIMlR0XAhJrYNd0gtBhApuZF6r2+7iHrATQdMfr0=";
+
+    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd sentry-cli \
+          --bash <($out/bin/sentry-cli completions bash) \
+          --fish <($out/bin/sentry-cli completions fish) \
+          --zsh <($out/bin/sentry-cli completions zsh)
+    '';
+
+    meta = {
+      homepage = "https://docs.sentry.io/cli/";
+      license = lib.licenses.bsd3;
+      description = "Command line utility to work with Sentry";
+      mainProgram = "sentry-cli";
+      changelog = "https://github.com/getsentry/sentry-cli/raw/${version}/CHANGELOG.md";
+      maintainers = with lib.maintainers; [ rizary ];
+    };
+  }
+  // lib.optionalAttrs stdenv.isDarwin {
+    # Disable the `swiftpm` `setupHook`.
+    dontUseSwiftpmBuild = true;
+    dontUseSwiftpmCheck = true;
+  }
+)
