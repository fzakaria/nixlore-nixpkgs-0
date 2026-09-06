From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android-mic: init at 2.2.9
Date: Sun, 06 Sep 2026 21:13:45 +0000
Message-ID: <560693.patch.38b7adb3dc35@nixpkgs.nixlore.dev>
In-Reply-To: <560693@nixpkgs.nixlore.dev>
References: <560693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560693/commits/38b7adb3dc3538975a0b1dabb1d41738c0bb5376
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.8 Flash
(cherry picked from commit 6dc5d9e5edb3943e2be26abd0759cee2c50fecd7)
---
 pkgs/by-name/an/android-mic/package.nix | 100 ++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/an/android-mic/package.nix

diff --git a/pkgs/by-name/an/android-mic/package.nix b/pkgs/by-name/an/android-mic/package.nix
new file mode 100644
index 000000000000..87c6a1714f7e
--- /dev/null
+++ b/pkgs/by-name/an/android-mic/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  rustPlatform,
+  libcosmicAppHook,
+  pkg-config,
+  protobuf,
+  just,
+  alsa-lib,
+  libjack2,
+  pipewire,
+  android-tools,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  rnnoiseModel = fetchurl {
+    url = "https://media.xiph.org/rnnoise/models/rnnoise_data-0a8755f8e2d834eff6a54714ecc7d75f9932e845df35f8b59bc52a7cfe6e8b37.tar.gz";
+    hash = "sha256-CodV+OLYNO/2pUcU7MfXX5ky6EXfNfi1m8UqfP5uizc=";
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "android-mic";
+  version = "2.2.9";
+
+  src = fetchFromGitHub {
+    owner = "teamclouday";
+    repo = "AndroidMic";
+    tag = finalAttrs.version;
+    hash = "sha256-YhkHK795WeRaGUIaBNWNAkaL836muFRZAZRmP0FEC6g=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/RustApp";
+
+  postPatch = ''
+    substituteInPlace justfile \
+      --replace-fail '`git rev-parse --short HEAD`' '"${finalAttrs.version}"'
+  '';
+
+  cargoHash = "sha256-Ar7kdIXl/2H3c83x7uw977PwShYqV4e2O9HXEeiZeAM=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    rustPlatform.bindgenHook
+    pkg-config
+    protobuf
+    just
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libjack2
+    pipewire
+  ];
+
+  env = {
+    PROTOC = lib.getExe protobuf;
+    ANDROID_MIC_COMMIT = finalAttrs.version;
+    RNNOISE_MODEL_PATH = "${rnnoiseModel}";
+  };
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "cargo-target-dir"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  preFixup = ''
+    libcosmicAppWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ android-tools ]})
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Use your Android phone as a microphone for your PC";
+    homepage = "https://github.com/teamclouday/AndroidMic";
+    changelog = "https://github.com/teamclouday/AndroidMic/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ irgendeinwer ];
+    platforms = lib.platforms.linux;
+    mainProgram = "android-mic";
+  };
+})
