From: =?utf-8?q?Patrick_Jos=C3=A9_Pereira?= <patrickelectric@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mavlink2rest: init at 1.1.1
Date: Thu, 05 Nov 2026 18:46:20 +0000
Message-ID: <583736.patch.80dba68f2b3b@nixpkgs.nixlore.dev>
In-Reply-To: <583736@nixpkgs.nixlore.dev>
References: <583736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583736/commits/80dba68f2b3bf11fac5eb4b994aba55cb69b1df5
X-GitHub-Login: patrickelectric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binary package: source builds need HTML and JS assets at build time.

Signed-off-by: Patrick José Pereira <patrickelectric@gmail.com>
---
 pkgs/by-name/ma/mavlink2rest/package.nix | 71 ++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ma/mavlink2rest/package.nix

diff --git a/pkgs/by-name/ma/mavlink2rest/package.nix b/pkgs/by-name/ma/mavlink2rest/package.nix
new file mode 100644
index 000000000000..d337adbf9c98
--- /dev/null
+++ b/pkgs/by-name/ma/mavlink2rest/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mavlink2rest";
+  version = "1.1.1";
+
+  # Project does not have a lock file, build.rs download files from the internet and
+  # does not accept local files. Updates are required to build from source.
+  src =
+    let
+      hashes = {
+        "x86_64-unknown-linux-musl" = "sha256-k11oV2tjESg3iCxxydo/2SsQosiKvSeJeyDh+0VMBtk=";
+        "aarch64-unknown-linux-musl" = "sha256-2a3HNpmDQRjYlc2MT4v+g81YseUUjpVSxaqlxMHOrvs=";
+        "armv7-unknown-linux-musleabihf" = "sha256-UV1irG68zT+/YAzc4rlQblQm3Q/E2evP9+IGFM0yCos=";
+        "x86_64-apple-darwin" = "sha256-tqV8ozLprkDgT1j7Oxt2empXVglSx5FRZOI4YNecBxI=";
+        "aarch64-apple-darwin" = "sha256-4rzM34kkAKuO4QMGm+GzAAuGkXj68sTUP9jXNWS4qWk=";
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
+          or (throw "mavlink2rest: no upstream binary for ${stdenv.hostPlatform.system}");
+    in
+    fetchurl {
+      url = "https://github.com/mavlink/mavlink2rest/releases/download/${finalAttrs.version}/mavlink2rest-${target}";
+      hash = hashes.${target};
+    };
+
+  dontUnpack = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 "$src" "$out/bin/mavlink2rest"
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "REST API server for MAVLink";
+    homepage = "https://github.com/mavlink/mavlink2rest";
+    changelog = "https://github.com/mavlink/mavlink2rest/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "mavlink2rest";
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
