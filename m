From: "Gianluca Zappavigna" <gzappavigna@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feynman: init at 0.5.74
Date: Thu, 26 Nov 2026 14:07:23 +0000
Message-ID: <593648.patch.261fc497b6f3@nixpkgs.nixlore.dev>
In-Reply-To: <593648@nixpkgs.nixlore.dev>
References: <593648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593648/commits/261fc497b6f3f0bc9a037ed73d36cacd600fe565
X-GitHub-Login: ZappD0S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi coding agent (deepseek-v4.1-flash-1017)
---
 pkgs/by-name/fe/feynman/package.nix | 82 +++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/fe/feynman/package.nix

diff --git a/pkgs/by-name/fe/feynman/package.nix b/pkgs/by-name/fe/feynman/package.nix
new file mode 100644
index 000000000000..6ed2aae93b74
--- /dev/null
+++ b/pkgs/by-name/fe/feynman/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  makeBinaryWrapper,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  python3,
+  ripgrep,
+  fd,
+  libxcb,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "feynman";
+  version = "0.5.74";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Companion-Inc";
+    repo = "feynman";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1tZo+FCyt0pyDYDIJAFegNjNvWvaDvU0+du5GMH1jFk=";
+  };
+
+  npmDepsHash = "sha256-BOPUNe1Yd4PjvpivFk8U58tYUMNaC2VqN+gwKWB8gFA=";
+  npmDepsFetcherVersion = 2;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+    libxcb
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libc.musl-x86_64.so.1"
+    "libc++.so.1"
+    "libc++abi.so.1"
+    "libunwind.so.1"
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/feynman \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          python3
+          ripgrep
+          fd
+        ]
+      } \
+      --set-default PI_SKIP_VERSION_CHECK 1 \
+      --set-default FEYNMAN_TELEMETRY off
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open source AI research agent";
+    homepage = "https://feynman.is/";
+    downloadPage = "https://www.npmjs.com/package/@companion-ai/feynman";
+    changelog = "https://github.com/Companion-Inc/feynman/blob/v${finalAttrs.version}/RELEASES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ZappD0S ];
+    mainProgram = "feynman";
+  };
+})
