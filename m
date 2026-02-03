From: "Cassie" <37855219+CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hyprwhspr-rs: init at 0.3.20
Date: Tue, 03 Feb 2026 05:07:11 +0000
Message-ID: <486473.patch.5775f3d6d3ab@nixpkgs.nixlore.dev>
In-Reply-To: <486473@nixpkgs.nixlore.dev>
References: <486473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486473/commits/5775f3d6d3abcc76f8571a6f372553fecfaf0d31
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprwhspr-rs/package.nix | 68 ++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprwhspr-rs/package.nix

diff --git a/pkgs/by-name/hy/hyprwhspr-rs/package.nix b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
new file mode 100644
index 000000000000..49b19f8cd2e2
--- /dev/null
+++ b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+  alsa-lib,
+  systemdLibs,
+  libxkbcommon,
+  makeWrapper,
+  versionCheckHook,
+  # hardware acceleration can be enabled by overriding whisper-cpp/onnxruntime or by editing config.cudaSupport/config.rocmSupport globals
+  whisper-cpp,
+  onnxruntime,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hyprwhspr-rs";
+  version = "0.3.20";
+
+  src = fetchFromGitHub {
+    owner = "better-slop";
+    repo = "hyprwhspr-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QCOzTbLBoygOLLN90840HHHFEaHdorf0CQOCuGpCIfo=";
+  };
+
+  cargoHash = "sha256-hLjWHMY2wpEfPfLIdfxDI21FrrC1QOWGRkTezkmzmGY=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openssl
+    alsa-lib
+    onnxruntime
+    systemdLibs
+    libxkbcommon
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/hyprwhspr-rs \
+      --prefix PATH : ${lib.makeBinPath [ whisper-cpp ]}
+    # default voice activation sounds
+    install -Dm644 assets/* -t $out/share/assets
+  '';
+
+  # provide onnx runtime libraries to prevent default behavior of downloading them during the build step
+  env = {
+    ORT_STRATEGY = "system";
+    ORT_LIB_LOCATION = "${lib.getLib onnxruntime}/lib";
+    ORT_PREFER_DYNAMIC_LINK = "1";
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Native speech-to-text voice dictation for Hyprland";
+    homepage = "https://github.com/better-slop/hyprwhspr-rs";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "hyprwhspr-rs";
+    maintainers = with lib.maintainers; [ CodeF53 ];
+  };
+})
