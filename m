From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] qtwirediff: move to by-name
Date: Sat, 31 Jan 2026 21:26:35 +0000
Message-ID: <485734.patch.d27ffb570609@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/d27ffb570609bd8bf692ce6ee278c4a380d21154
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sniffers/qtwirediff/default.nix           | 61 -------------------
 pkgs/by-name/qt/qtwirediff/package.nix        | 58 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/networking/sniffers/qtwirediff/default.nix
 create mode 100644 pkgs/by-name/qt/qtwirediff/package.nix

diff --git a/pkgs/applications/networking/sniffers/qtwirediff/default.nix b/pkgs/applications/networking/sniffers/qtwirediff/default.nix
deleted file mode 100644
index f5be6f968381..000000000000
--- a/pkgs/applications/networking/sniffers/qtwirediff/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qtbase,
-  qmake,
-  qtwayland,
-  wrapQtAppsHook,
-  wireshark-cli,
-}:
-
-stdenv.mkDerivation {
-  pname = "qtwirediff";
-  version = "unstable-2023-03-07";
-
-  src = fetchFromGitHub {
-    owner = "aaptel";
-    repo = "qtwirediff";
-    rev = "e0a38180cdf9d94b7535c441487dcefb3a8ec72e";
-    hash = "sha256-QS4PslSHe2qhxayF7IHvtFASgd4A7vVtSY8tFQ6dqXM=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qtwayland
-  ];
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    cp -r qtwirediff.app $out/Applications
-    makeWrapper $out/{Applications/qtwirediff.app/Contents/MacOS,bin}/qtwirediff
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm755 -T qtwirediff $out/bin/qtwirediff
-    wrapProgram $out/bin/qtwirediff \
-      --prefix PATH : "${lib.makeBinPath [ wireshark-cli ]}"
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Debugging tool to diff network traffic leveraging Wireshark";
-    mainProgram = "qtwirediff";
-    homepage = "https://github.com/aaptel/qtwirediff";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    # error: assignment of member 'trivial' in read-only object
-    broken = true;
-  };
-}
diff --git a/pkgs/by-name/qt/qtwirediff/package.nix b/pkgs/by-name/qt/qtwirediff/package.nix
new file mode 100644
index 000000000000..c042a560e7d8
--- /dev/null
+++ b/pkgs/by-name/qt/qtwirediff/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  wireshark-cli,
+}:
+
+stdenv.mkDerivation {
+  pname = "qtwirediff";
+  version = "unstable-2023-03-07";
+
+  src = fetchFromGitHub {
+    owner = "aaptel";
+    repo = "qtwirediff";
+    rev = "e0a38180cdf9d94b7535c441487dcefb3a8ec72e";
+    hash = "sha256-QS4PslSHe2qhxayF7IHvtFASgd4A7vVtSY8tFQ6dqXM=";
+  };
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qt6.qtwayland
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r qtwirediff.app $out/Applications
+    makeWrapper $out/{Applications/qtwirediff.app/Contents/MacOS,bin}/qtwirediff
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm755 -T qtwirediff $out/bin/qtwirediff
+    wrapProgram $out/bin/qtwirediff \
+      --prefix PATH : "${lib.makeBinPath [ wireshark-cli ]}"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Debugging tool to diff network traffic leveraging Wireshark";
+    mainProgram = "qtwirediff";
+    homepage = "https://github.com/aaptel/qtwirediff";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    # error: assignment of member 'trivial' in read-only object
+    broken = true;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28e8a7fe7623..97b383917ba1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9839,8 +9839,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  qtwirediff = qt6Packages.callPackage ../applications/networking/sniffers/qtwirediff { };
-
   tshark = wireshark-cli;
   wireshark-cli = wireshark.override { withQt = false; };
 
