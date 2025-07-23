From: "Jinser Kafka" <aimer@purejs.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] goldfish: init at 17.11.20
Date: Wed, 23 Jul 2025 20:55:15 +0000
Message-ID: <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
In-Reply-To: <427863@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863/commits/d7abdeb938c8e7b86f761836fe5421a43e98f0d8
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: yorenapu <reamflomjaisknuk@outlook.com>
Co-authored-by: Sizhe Zhao <prc.zhao@outlook.com>
---
 pkgs/by-name/go/goldfish/package.nix | 90 ++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/go/goldfish/package.nix

diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
new file mode 100644
index 000000000000..e8eb4abff7f1
--- /dev/null
+++ b/pkgs/by-name/go/goldfish/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+
+  buildPackages,
+  windows,
+
+  s7,
+  tbox,
+  isocline,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "goldfish";
+  version = "17.11.20";
+
+  src = fetchFromGitHub {
+    owner = "XmacsLabs";
+    repo = "goldfish";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eRo7H2z+389kQs0X1XX7nN+uVaSkU2Nr+Q98RoCz6uw=";
+  };
+
+  nativeBuildInputs = with buildPackages; [
+    xmake
+    # make xmake happy
+    (writers.writeBashBin "git" "exit 0")
+    writableTmpDirAsHomeHook
+  ];
+  buildInputs = [
+    s7
+    tbox
+    isocline
+  ]
+  ++ lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
+
+  env.NIX_LDFLAGS = lib.escapeShellArgs (
+    lib.optionals stdenv.hostPlatform.isMinGW [
+      "-lpthread"
+      "-lws2_32"
+    ]
+  );
+
+  configurePhase = ''
+    runHook preConfigure
+    xmake global --network=private
+    xmake config -m release --yes -vD \
+      --repl=y --ccache=n             \
+      --system-deps=y --pin-deps=n    \
+    ${lib.optionalString stdenv.hostPlatform.isMinGW ''
+      --toolchain=mingw --mingw=${stdenv.cc.outPath}
+    ''}
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    xmake build --yes -j $NIX_BUILD_CORES -vD goldfish
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # On MinGW, xmake builds 'goldfish.exe', but expects 'goldfish' for install.
+    # Rename for xmake install, then rename back for Windows conventions.
+    ${lib.optionalString stdenv.hostPlatform.isMinGW ''
+      mv bin/goldfish.exe bin/goldfish
+    ''}
+    xmake install -vD -o $out goldfish
+    ${lib.optionalString stdenv.hostPlatform.isMinGW ''
+      mv $out/bin/goldfish $out/bin/goldfish.exe
+    ''}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "R7RS-small scheme implementation based on s7 scheme";
+    homepage = "https://gitee.com/XmacsLabs/goldfish";
+    license = lib.licenses.asl20;
+    mainProgram = "goldfish";
+    # Do not use `with lib.platforms`,
+    # since the outer environment already has a `windows` variable
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    maintainers = with lib.maintainers; [ jinser ];
+  };
+})
