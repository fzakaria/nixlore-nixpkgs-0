From: "Ketan Vijayvargiya" <vijayvar@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ersatztv-next: init at 0.2.4
Date: Sun, 01 Nov 2026 02:03:49 +0000
Message-ID: <581614.patch.fa37c0a86f94@nixpkgs.nixlore.dev>
In-Reply-To: <581614@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614/commits/fa37c0a86f94b358941fe8cc66c1087ff42710ea
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ErsatzTV Next is the Rust rewrite of the ErsatzTV streaming engine. It is the
default streaming engine of ErsatzTV (legacy) and can also run standalone.

https://github.com/ErsatzTV/next

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/er/ersatztv-next/package.nix | 78 +++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/er/ersatztv-next/package.nix

diff --git a/pkgs/by-name/er/ersatztv-next/package.nix b/pkgs/by-name/er/ersatztv-next/package.nix
new file mode 100644
index 000000000000..1202e32a99d1
--- /dev/null
+++ b/pkgs/by-name/er/ersatztv-next/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  addDriverRunpath,
+  cacert,
+  ffmpeg,
+  libva,
+  libvpl,
+  ocl-icd,
+  vulkan-loader,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ersatztv-next";
+  version = "0.2.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ErsatzTV";
+    repo = "next";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y2Q07NzlmtFxlY1oNeIyZCoVB92dIHCecjtleIbJwik=";
+  };
+
+  cargoHash = "sha256-YQ19V+KaD2bkB0ZJ4h2sre4jbeQUoDRcEvIrV7ZA8Ec=";
+
+  nativeBuildInputs = [
+    addDriverRunpath
+    makeWrapper
+  ];
+
+  env.ETV_VERSION = finalAttrs.version;
+
+  cargoBuildFlags = [ "--workspace" ];
+
+  nativeCheckInputs = [
+    cacert # reqwest can't build a client without system CAs
+    ffmpeg
+  ];
+  cargoTestFlags = [ "--workspace" ];
+
+  postInstall = ''
+    rm $out/bin/gen-channel-config-schema $out/bin/gen-lineup-config-schema $out/bin/probe_capabilities
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    for bin in $out/bin/*; do
+      patchelf --add-rpath ${lib.makeLibraryPath finalAttrs.passthru.runtimeLibs} "$bin"
+      addDriverRunpath "$bin"
+      wrapProgram "$bin" --suffix PATH : ${lib.makeBinPath finalAttrs.passthru.runtimeDeps}
+    done
+  '';
+
+  passthru = {
+    # The *-sys crates dlopen these to probe hardware acceleration
+    runtimeLibs = [
+      libva
+      libvpl
+      ocl-icd
+      vulkan-loader
+    ];
+    runtimeDeps = [ ffmpeg ];
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Streaming engine for ErsatzTV that transcodes playouts into live IPTV channels";
+    homepage = "https://ersatztv.org/next-docs/";
+    changelog = "https://github.com/ErsatzTV/next/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ font44 ];
+    mainProgram = "ersatztv";
+  };
+})
