From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raddebugger: init at v0.9.29-alpha
Date: Fri, 21 Aug 2026 22:22:35 +0000
Message-ID: <555219.patch.187a2deb7757@nixpkgs.nixlore.dev>
In-Reply-To: <555219@nixpkgs.nixlore.dev>
References: <555219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555219/commits/187a2deb77573de5a819ba2b1ba4c84eb0ae5930
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raddebugger/package.nix | 123 ++++++++++++++++++++++++
 1 file changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/ra/raddebugger/package.nix

diff --git a/pkgs/by-name/ra/raddebugger/package.nix b/pkgs/by-name/ra/raddebugger/package.nix
new file mode 100644
index 000000000000..824955d2ddb8
--- /dev/null
+++ b/pkgs/by-name/ra/raddebugger/package.nix
@@ -0,0 +1,123 @@
+{
+  clangStdenv,
+  copyDesktopItems,
+  fetchFromGitHub,
+  freetype,
+  gccStdenv,
+  lib,
+  libGL,
+  libllvm,
+  libx11,
+  libxext,
+  libxfixes,
+  makeDesktopItem,
+  makeWrapper,
+  raddebugger,
+  zenity,
+}:
+
+let
+  stdenv = clangStdenv;
+  compiler = stdenv.cc.cc.pname;
+in
+assert compiler == "gcc" || compiler == "clang";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "raddebugger";
+  version = "0.9.29-alpha";
+
+  src = fetchFromGitHub {
+    owner = "EpicGames";
+    repo = "raddebugger";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IQNicRWKdIamDeQU1RRceRR2QgoUlomQYoeCgepO10w=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildInputs = [
+    freetype
+    libGL
+    libx11
+    libxext
+    libxfixes
+  ];
+
+  postPatch = ''
+    patchShebangs build.sh
+
+    substituteInPlace build.sh \
+      --replace-fail 'git_hash=$(git describe --always --dirty)' 'git_hash="v${finalAttrs.version}"' \
+      --replace-fail 'git_hash_full=$(git rev-parse HEAD)' 'git_hash_full="v${finalAttrs.version}"'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./build.sh ${compiler} release raddbg radlink radbin
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp build/raddbg  $out/bin/
+    cp build/radlink $out/bin/
+    cp build/radbin  $out/bin/
+
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    cp data/logo.png $out/share/icons/hicolor/256x256/apps/raddbg.png
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = {
+      raddebugger-gcc = raddebugger.override { clangStdenv = gccStdenv; };
+    };
+  };
+
+  postFixup = ''
+    wrapProgram $out/bin/raddbg \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          libllvm
+          zenity
+        ]
+      }"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "raddbg";
+      desktopName = "RAD Debugger";
+      genericName = "Debugger";
+      comment = "A native, user-mode, multi-process, graphical debugger";
+      exec = "raddbg %U";
+      icon = "raddbg";
+      categories = [
+        "Development"
+        "Debugger"
+      ];
+      terminal = false;
+      startupNotify = true;
+      startupWMClass = "RADDBG";
+    })
+  ];
+
+  meta = with lib; {
+    description = "A native, user-mode, multi-process, graphical debugger.";
+    homepage = "https://github.com/EpicGames/raddebugger";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "raddbg";
+    maintainers = with lib.maintainers; [ atomicptr ];
+  };
+})
