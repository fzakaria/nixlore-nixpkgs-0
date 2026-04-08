From: "Puneet Matharu" <puneet.matharu@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cmakefmt: init at 0.2.0
Date: Wed, 08 Apr 2026 16:36:23 +0000
Message-ID: <507994.patch.51c8f2ec9fd4@nixpkgs.nixlore.dev>
In-Reply-To: <507994@nixpkgs.nixlore.dev>
References: <507994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507994/commits/51c8f2ec9fd4a7b979c07f0585491320775bf121
X-GitHub-Login: puneetmatharu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fast, correct, configurable CMake formatter written in Rust.
Drop-in replacement for cmake-format with full legacy config
conversion support.

https://cmakefmt.dev
---
 pkgs/by-name/cm/cmakefmt/package.nix | 74 ++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmakefmt/package.nix

diff --git a/pkgs/by-name/cm/cmakefmt/package.nix b/pkgs/by-name/cm/cmakefmt/package.nix
new file mode 100644
index 000000000000..19b697f22161
--- /dev/null
+++ b/pkgs/by-name/cm/cmakefmt/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  autoPatchelfHook,
+  gcc-unwrapped,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cmakefmt";
+  version = "0.2.0";
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://github.com/cmakefmt/cmakefmt/releases/download/v${finalAttrs.version}/cmakefmt-${finalAttrs.version}-x86_64-unknown-linux-musl.tar.gz";
+        hash = "sha256-Ps/6tIObs97gTbwJIkAbNsL/fVAW5Of2DP+PrmWhlIE=";
+      }
+    else if stdenv.hostPlatform.system == "aarch64-linux" then
+      fetchurl {
+        url = "https://github.com/cmakefmt/cmakefmt/releases/download/v${finalAttrs.version}/cmakefmt-${finalAttrs.version}-aarch64-unknown-linux-gnu.tar.gz";
+        hash = "sha256-VWLw4MHegWfLnjKIBDlKpYO3e3rvApAEE2vD9yRGPew=";
+      }
+    else if stdenv.hostPlatform.system == "x86_64-darwin" then
+      fetchurl {
+        url = "https://github.com/cmakefmt/cmakefmt/releases/download/v${finalAttrs.version}/cmakefmt-${finalAttrs.version}-x86_64-apple-darwin.tar.gz";
+        hash = "sha256-4L1cAECf9MMiAUCnwfSc71py5ldUCfeCiXtAQ0/oOns=";
+      }
+    else if stdenv.hostPlatform.system == "aarch64-darwin" then
+      fetchurl {
+        url = "https://github.com/cmakefmt/cmakefmt/releases/download/v${finalAttrs.version}/cmakefmt-${finalAttrs.version}-aarch64-apple-darwin.tar.gz";
+        hash = "sha256-RoNHwgt2TJi1rkMzrfMT+AlUSjHY+bLQyXJIKGm2n68=";
+      }
+    else
+      throw "cmakefmt: unsupported system ${stdenv.hostPlatform.system}";
+
+  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
+  buildInputs = lib.optionals (stdenv.isLinux && stdenv.hostPlatform.system == "aarch64-linux") [
+    gcc-unwrapped.lib
+  ];
+
+  unpackPhase = ''
+    tar -xzf $src
+    cd cmakefmt-${finalAttrs.version}-*
+  '';
+
+  installPhase = ''
+    install -Dm755 cmakefmt $out/bin/cmakefmt
+  '';
+
+  meta = {
+    description = "A fast, correct CMake formatter";
+    longDescription = ''
+      cmakefmt is a fast, correct, configurable CMake formatter written in
+      Rust. It is a native-binary drop-in replacement for cmake-format with
+      full legacy config conversion support.
+    '';
+    homepage = "https://cmakefmt.dev";
+    changelog = "https://github.com/cmakefmt/cmakefmt/blob/main/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ puneetmatharu ];
+    mainProgram = "cmakefmt";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+})
