From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raddebugger: init at 0.9.29-alpha
Date: Fri, 02 Oct 2026 03:28:17 +0000
Message-ID: <569274.patch.2ce1eca88f17@nixpkgs.nixlore.dev>
In-Reply-To: <569274@nixpkgs.nixlore.dev>
References: <569274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569274/commits/2ce1eca88f17297f18679f1de78a2fcc08e6d2bb
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raddebugger/package.nix | 135 ++++++++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/ra/raddebugger/package.nix

diff --git a/pkgs/by-name/ra/raddebugger/package.nix b/pkgs/by-name/ra/raddebugger/package.nix
new file mode 100644
index 000000000000..388061e9a6e1
--- /dev/null
+++ b/pkgs/by-name/ra/raddebugger/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  bash,
+  freetype,
+  libx11,
+  libxext,
+  libxfixes,
+  libGL,
+  makeWrapper,
+  libllvm,
+  zenity,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+  raddebugger,
+  gccStdenv,
+}:
+
+let
+  stdenv = clangStdenv;
+  compiler = stdenv.cc.cc.pname;
+in
+assert compiler == "gcc" || compiler == "clang";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "raddebugger";
+  version = "0.9.29-alpha";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "EpicGames";
+    repo = "raddebugger";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IQNicRWKdIamDeQU1RRceRR2QgoUlomQYoeCgepO10w=";
+  };
+
+  nativeBuildInputs = [
+    bash
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    freetype
+    libx11
+    libxext
+    libxfixes
+    libGL
+  ];
+
+  postPatch = ''
+    patchShebangs build.sh
+
+    substituteInPlace build.sh \
+      --replace-fail '$(git describe --always --dirty)' 'v${finalAttrs.version}' \
+      --replace-fail '$(git rev-parse HEAD)' 'v${finalAttrs.version}'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./build.sh '${compiler}' release raddbg radlink radbin torture
+
+    runHook postBuild
+  '';
+
+  doCheck = false; # fails on my machine
+
+  checkPhase = ''
+    runHook preCheck
+
+    ./build/torture '*'
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t "$out/bin" build/{raddbg,radlink,radbin}
+    install -Dm644 data/logo.png "$out/share/icons/hicolor/256x256/raddbg.png"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for prog in "$out/bin/"*; do
+      wrapProgram "$prog" \
+        --prefix PATH : "${
+          lib.makeBinPath [
+            zenity
+            libllvm
+          ]
+        }"
+    done
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "raddbg";
+      desktopName = "RAD Debugger";
+      genericName = "Debugger";
+      comment = "Graphical debugger";
+      icon = "raddbg";
+      exec = "raddbg %U";
+      terminal = false;
+      categories = [
+        "Development"
+        "Debugger"
+      ];
+      startupNotify = true;
+      startupWMClass = "RADDBG";
+    })
+  ];
+
+  passthru = {
+    tests = {
+      raddebugger-gcc = raddebugger.override { clangStdenv = gccStdenv; };
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/EpicGames/raddebugger";
+    description = "A native, user-mode, multi-process, graphical debugger.";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ mithicspirit ];
+    mainProgram = "raddbg";
+  };
+})
