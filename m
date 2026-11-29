From: "elysia" <138299204+NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] untcc: init at 1.1
Date: Sun, 29 Nov 2026 10:47:49 +0000
Message-ID: <594976.patch.55a5e9a77b0c@nixpkgs.nixlore.dev>
In-Reply-To: <594976@nixpkgs.nixlore.dev>
References: <594976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594976/commits/55a5e9a77b0c9448ae5fdc9e37acc80664e45cf0
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-sol)
---
 pkgs/by-name/un/untcc/package.nix | 61 +++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/un/untcc/package.nix

diff --git a/pkgs/by-name/un/untcc/package.nix b/pkgs/by-name/un/untcc/package.nix
new file mode 100644
index 000000000000..432a2d10b95d
--- /dev/null
+++ b/pkgs/by-name/un/untcc/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "untcc";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "sunnyyoung";
+    repo = "untcc";
+    tag = finalAttrs.version;
+    hash = "sha256-tWXGyfmjgL3Oin93gOtlVHPr7YN0n5bQgc8UKvMw3qM=";
+  };
+
+  strictDeps = true;
+  dontConfigure = true;
+
+  # Apple Clang names this key ptrauth_key_block_function; upstream Clang
+  # exposes the same key as ptrauth_key_asia.
+  postPatch = ''
+    substituteInPlace Sources/Remote.m \
+      --replace-fail ptrauth_key_block_function ptrauth_key_asia
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -arch arm64e -std=gnu17 -mmacosx-version-min=15.0 \
+      -DUNTCC_VERSION='"${finalAttrs.version}"' \
+      -fobjc-arc -O2 -c Sources/main.m -o main.o
+    $CC -arch arm64e -std=gnu17 -mmacosx-version-min=15.0 \
+      -fblocks -fno-objc-arc -fno-stack-protector -fno-builtin \
+      -fno-asynchronous-unwind-tables -fno-unwind-tables \
+      -c Sources/Remote.m -o Remote.o
+    $CC -arch arm64e -mmacosx-version-min=15.0 \
+      main.o Remote.o \
+      -framework Foundation -framework CoreFoundation \
+      -framework ApplicationServices -framework CoreGraphics \
+      -o untcc
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 untcc $out/bin/untcc
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "In-memory TCC bypass for macOS";
+    homepage = "https://github.com/sunnyyoung/untcc";
+    license = lib.licenses.mit;
+    mainProgram = "untcc";
+    maintainers = [ ];
+    platforms = [ "aarch64-darwin" ];
+  };
+})
