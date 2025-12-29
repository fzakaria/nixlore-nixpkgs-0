From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fresh-editor: init at 0.1.65
Date: Mon, 29 Dec 2025 15:24:56 +0000
Message-ID: <475070.patch.92055c1b8dca@nixpkgs.nixlore.dev>
In-Reply-To: <475070@nixpkgs.nixlore.dev>
References: <475070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475070/commits/92055c1b8dcaa2f7de71e678155c93ee3cff9773
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fresh-editor/fetchers.nix    | 21 ++++++
 pkgs/by-name/fr/fresh-editor/librusty_v8.nix | 12 ++++
 pkgs/by-name/fr/fresh-editor/package.nix     | 71 ++++++++++++++++++++
 3 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/fr/fresh-editor/fetchers.nix
 create mode 100644 pkgs/by-name/fr/fresh-editor/librusty_v8.nix
 create mode 100644 pkgs/by-name/fr/fresh-editor/package.nix

diff --git a/pkgs/by-name/fr/fresh-editor/fetchers.nix b/pkgs/by-name/fr/fresh-editor/fetchers.nix
new file mode 100644
index 000000000000..b98b4aa6fa12
--- /dev/null
+++ b/pkgs/by-name/fr/fresh-editor/fetchers.nix
@@ -0,0 +1,21 @@
+# not a stable interface, do not reference outside the deno package but make a
+# copy if you need
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+{
+  fetchLibrustyV8 =
+    args:
+    fetchurl {
+      name = "librusty_v8-${args.version}";
+      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+      sha256 = args.shas.${stdenv.hostPlatform.system};
+      meta = {
+        inherit (args) version;
+        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      };
+    };
+}
diff --git a/pkgs/by-name/fr/fresh-editor/librusty_v8.nix b/pkgs/by-name/fr/fresh-editor/librusty_v8.nix
new file mode 100644
index 000000000000..1d0e8a490f2c
--- /dev/null
+++ b/pkgs/by-name/fr/fresh-editor/librusty_v8.nix
@@ -0,0 +1,12 @@
+# auto-generated file -- DO NOT EDIT!
+{ fetchLibrustyV8 }:
+
+fetchLibrustyV8 {
+  version = "142.2.0";
+  shas = {
+    x86_64-linux = "sha256-xHmofo8wTNg88/TuC2pX2OHDRYtHncoSvSBnTV65o+0=";
+    aarch64-linux = "sha256-24q6wX8RTRX1tMGqgcz9/wN3Y+hWxM2SEuVrYhECyS8=";
+    x86_64-darwin = "sha256-u7fImeadycU1gS5m+m35WZA/G2SOdPrLOMafY54JwY4=";
+    aarch64-darwin = "sha256-XvJ7M5XxOzmevv+nPpy/mvEDD1MfHr986bImvDG0o4U=";
+  };
+}
diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
new file mode 100644
index 000000000000..de975c3ae001
--- /dev/null
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  callPackage,
+  rustPlatform,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  gzip,
+  gitMinimal,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  librusty_v8 ? callPackage ./librusty_v8.nix {
+    inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
+  },
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fresh";
+  version = "0.1.65";
+
+  src = fetchFromGitHub {
+    owner = "sinelaw";
+    repo = "fresh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eSpu95r5v28wP1l6GuNFT9h+NpiS2AAbZ+d6mK9JTCM=";
+  };
+
+  cargoHash = "sha256-P2o8rJVrw+g8M3iiK1fY9/+Sxse1SSChwJ+NJwRI0Io=";
+
+  nativeBuildInputs = [
+    pkg-config
+    gzip
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  # Permission denied errors
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=services::release_checker::tests::"
+  ];
+
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+  ];
+
+  env = {
+    RUSTY_V8_ARCHIVE = librusty_v8;
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-based text editor with LSP support and TypeScript plugins";
+    homepage = "https://github.com/sinelaw/fresh";
+    changelog = "https://github.com/sinelaw/fresh/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "fresh";
+    maintainers = with lib.maintainers; [ chillcicada ];
+  };
+})
