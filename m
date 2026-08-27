From: "Yunor743" <hugo@perinazzo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustinel: init at 1.3.0
Date: Thu, 27 Aug 2026 12:10:00 +0000
Message-ID: <557031.patch.ce10d2f066a2@nixpkgs.nixlore.dev>
In-Reply-To: <557031@nixpkgs.nixlore.dev>
References: <557031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557031/commits/ce10d2f066a20f7613ff65282db20cc5d0ffb4a4
X-GitHub-Login: Yunor743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds rustinel, an open-source endpoint detection engine using eBPF,
Sigma, YARA, and IOC matching for Windows, Linux, and macOS.

Packages the prebuilt static musl binary from GitHub releases rather
than building from source. Building rustinel requires a nightly Rust
toolchain + bpf-linker for the eBPF program, which is heavy and fragile
in the nixpkgs build environment. The musl release tarballs are fully
static binaries that work unchanged in the Nix store.

Only x86_64-linux and aarch64-linux are supported (Linux eBPF requires
kernel 5.8+ with BTF). Windows and macOS are out of scope for nixpkgs.

Contents:
- $out/bin/rustinel: the agent binary
- $out/share/rustinel/rules/{sigma,yara,ioc}/: demo rules for testing
- $out/share/rustinel/config.example.toml: unmodified reference config

No wrapper or config injection. Discovery is left to the upstream
logic (--config, RUSTINEL_CONFIG, managed path /etc/rustinel/config.toml).
A NixOS module (services.rustinel) is planned for a follow-up PR.

passthru.updateScript = nix-update-script for automated version bumps
and hash recomputation.

Assisted-by: opencode (model: z-ai/glm-5.2)
---
 pkgs/by-name/ru/rustinel/package.nix | 67 ++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustinel/package.nix

diff --git a/pkgs/by-name/ru/rustinel/package.nix b/pkgs/by-name/ru/rustinel/package.nix
new file mode 100644
index 000000000000..4fcb043242a5
--- /dev/null
+++ b/pkgs/by-name/ru/rustinel/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+}:
+
+let
+  inherit (stdenvNoCC.hostPlatform) system;
+
+  version = "1.3.0";
+
+  hashes = {
+    x86_64-linux = "sha256-Co3Pn9PyiFn7MDPA8wV2RttdmvvlEFjVHpCZwPBuFV0=";
+    aarch64-linux = "sha256-DhV5OkCSBnHckq2cAeEjC7PwCtJU3+uorVJtHcWPNYM=";
+  };
+
+  archName =
+    {
+      x86_64-linux = "x86_64-unknown-linux-musl";
+      aarch64-linux = "aarch64-unknown-linux-musl";
+    }
+    .${system};
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rustinel";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/Karib0u/rustinel/releases/download/v${finalAttrs.version}/rustinel-${finalAttrs.version}-${archName}.tar.gz";
+    hash = hashes.${system};
+  };
+
+  sourceRoot = "rustinel-${finalAttrs.version}-${archName}";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/rustinel/rules/{sigma,yara,ioc}
+
+    install -Dm755 rustinel $out/bin/rustinel
+
+    cp -r rules/sigma/* $out/share/rustinel/rules/sigma/
+    cp -r rules/yara/* $out/share/rustinel/rules/yara/
+    cp -r rules/ioc/* $out/share/rustinel/rules/ioc/
+
+    install -Dm644 config.toml $out/share/rustinel/config.example.toml
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source endpoint detection engine using eBPF, Sigma, YARA, and IOC matching";
+    homepage = "https://github.com/Karib0u/rustinel";
+    changelog = "https://github.com/Karib0u/rustinel/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ yunor743 ];
+    platforms = lib.attrNames hashes;
+    mainProgram = "rustinel";
+  };
+})
