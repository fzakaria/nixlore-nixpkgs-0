From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visusort: init at 0-unstable-2025-09-02
Date: Fri, 15 Aug 2025 11:14:35 +0000
Message-ID: <433963.patch.3892df8d68bc@nixpkgs.nixlore.dev>
In-Reply-To: <433963@nixpkgs.nixlore.dev>
References: <433963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433963/commits/3892df8d68bc356b60b381b09d9a595b0b6c7c92
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visusort/package.nix | 63 ++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/vi/visusort/package.nix

diff --git a/pkgs/by-name/vi/visusort/package.nix b/pkgs/by-name/vi/visusort/package.nix
new file mode 100644
index 000000000000..b0b8ab1b35c8
--- /dev/null
+++ b/pkgs/by-name/vi/visusort/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Minimal,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "visusort";
+  version = "0-unstable-2025-09-02";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crypticsaiyan";
+    repo = "visusort";
+    rev = "ef6355879aa2d81dee5a5d3c2d5dedd37ba95a36";
+    hash = "sha256-gylaICSdbinyrVdUhbxdkGZEAVNVmXWVpuOp0uFd3ow=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postPatch = ''
+    substituteInPlace visusort.py \
+      --replace-fail './main' '${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}-cli'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CXX $(find . -name "*.cpp") \
+      --output=${finalAttrs.meta.mainProgram}-cli \
+      --optimize=3
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ${finalAttrs.meta.mainProgram}-cli --target-directory=$out/bin
+    install -Dm644 visusort.py --target-directory=$out/lib
+
+    makeWrapper ${lib.getExe python3Minimal} $out/bin/${finalAttrs.meta.mainProgram} \
+      --add-flags $out/lib/visusort.py
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "TUI and CLI tool to visualize sorting algorithms";
+    homepage = "https://github.com/crypticsaiyan/visusort";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "visusort";
+    platforms = lib.platforms.unix;
+  };
+})
