From: =?utf-8?q?Patrick_Jos=C3=A9_Pereira?= <patrickelectric@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mavlink-server: init at 0.11.1
Date: Thu, 19 Nov 2026 19:11:32 +0000
Message-ID: <590561.patch.0df22ff85049@nixpkgs.nixlore.dev>
In-Reply-To: <590561@nixpkgs.nixlore.dev>
References: <590561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590561/commits/0df22ff850494a2a3bd71f6683497d2ffa8ab01a
X-GitHub-Login: patrickelectric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mavlink-server/package.nix | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ma/mavlink-server/package.nix

diff --git a/pkgs/by-name/ma/mavlink-server/package.nix b/pkgs/by-name/ma/mavlink-server/package.nix
new file mode 100644
index 000000000000..b67199d8ca41
--- /dev/null
+++ b/pkgs/by-name/ma/mavlink-server/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mavlink-server";
+  version = "0.11.1";
+
+  # build.rs installs rustup targets and trunk to build the wasm frontend and reads
+  # git metadata, so building from source needs changes upstream first.
+  src =
+    let
+      hashes = {
+        "x86_64-unknown-linux-musl" = "sha256-kqMTlol1dBmG7yHre+4JhDQzLvYYgCCYwl1+mj2Z8LY=";
+        "aarch64-unknown-linux-musl" = "sha256-6A1hEzKeR+1zRzwM0NeTpxG11g0Ts1OFMgUb4mlB788=";
+        "armv7-unknown-linux-musleabihf" = "sha256-XS4Q5NekyQ4asKvYRDgMC+T8skCIBlZtBPzbm4IVHXs=";
+        "x86_64-apple-darwin" = "sha256-jeFI9e1aR/4eY6B7LPIy3Q/f/Dkxt4SlvVYq0gy59+g=";
+        "aarch64-apple-darwin" = "sha256-R/Q/FZRg0Gmzk3qqmyjCVSaPVrhEyMKNUuBWTHWhpqM=";
+      };
+
+      systemToTarget = {
+        "x86_64-linux" = "x86_64-unknown-linux-musl";
+        "aarch64-linux" = "aarch64-unknown-linux-musl";
+        "armv7l-linux" = "armv7-unknown-linux-musleabihf";
+        "x86_64-darwin" = "x86_64-apple-darwin";
+        "aarch64-darwin" = "aarch64-apple-darwin";
+      };
+
+      target =
+        systemToTarget.${stdenv.hostPlatform.system}
+          or (throw "mavlink-server: no upstream binary for ${stdenv.hostPlatform.system}");
+    in
+    fetchurl {
+      url = "https://github.com/bluerobotics/mavlink-server/releases/download/${finalAttrs.version}/mavlink-server-${target}";
+      hash = hashes.${target};
+    };
+
+  dontUnpack = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 "$src" "$out/bin/mavlink-server"
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "MAVLink router and broker with a REST API and web interface";
+    homepage = "https://github.com/bluerobotics/mavlink-server";
+    changelog = "https://github.com/bluerobotics/mavlink-server/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "mavlink-server";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "armv7l-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ patrickelectric ];
+  };
+})
