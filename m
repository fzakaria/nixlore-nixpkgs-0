From: "Leandro Emmanuel Reina Kiperman" <leandro@kip93.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insta360link: init at 0-unstable-2026.11.05
Date: Thu, 03 Dec 2026 15:53:27 +0000
Message-ID: <597094.patch.1bd09ae7fc49@nixpkgs.nixlore.dev>
In-Reply-To: <597094@nixpkgs.nixlore.dev>
References: <597094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597094/commits/1bd09ae7fc498effa3ffa59c5a583f9e9aa6c570
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insta360link/package.nix | 101 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   3 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/in/insta360link/package.nix

diff --git a/pkgs/by-name/in/insta360link/package.nix b/pkgs/by-name/in/insta360link/package.nix
new file mode 100644
index 000000000000..f525735ee127
--- /dev/null
+++ b/pkgs/by-name/in/insta360link/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  makeDesktopItem,
+  fpc,
+
+  withGui ? false,
+  lazarus-qt6,
+  libx11,
+  qt6,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation {
+  __structuredAttrs = true;
+
+  pname = "insta360link";
+  version = "0-unstable-2026.11.05";
+
+  src = fetchFromGitHub {
+    owner = "vrwallace";
+    repo = "Insta360-Link-1-and-2-Controller-for-Linux";
+    rev = "650a529389388c3e09ed909e900e607dcbd1c977";
+    hash = "sha256-ha7iR3BCpxTeaPhgPxCHveRbJhVznWiasRGiWWf/Zhc=";
+  };
+  patches = lib.optionals withGui [
+    # https://github.com/vrwallace/Insta360-Link-1-and-2-Controller-for-Linux/pull/5
+    (fetchpatch {
+      name = "qt6-support";
+      url = "https://github.com/vrwallace/Insta360-Link-1-and-2-Controller-for-Linux/commit/66208b9eb9b1a147f9d4cea65b25de199e126be3.patch";
+      hash = "sha256-1fXLX1uWQ6a8I66D6JaXSZ32nYcy3x8Qdlas8EsxSME=";
+    })
+  ];
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    fpc
+  ]
+  ++ lib.optionals withGui [
+    lazarus-qt6
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = lib.optionals withGui [
+    libx11
+    qt6.qtbase
+    qt6.qtwayland
+    qt6Packages.libqtpas
+  ];
+  env = lib.optionalAttrs withGui {
+    NIX_LDFLAGS = toString [
+      "-lQt6Pas"
+      "-lX11"
+    ];
+  };
+
+  buildPhase = ''
+    fpc -Mobjfpc -Sh -gl linkctl.pas
+    ${lib.optionalString withGui ''
+      export HOME=$(mktemp -d)
+      lazbuild --lazarusdir=${lazarus-qt6}/share/lazarus \
+        --build-mode=Release --widgetset=qt6 insta360linkgui.lpi
+    ''}
+  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    mv linkctl $out/bin
+    ${lib.optionalString withGui ''
+      mv insta360linkgui $out/bin
+    ''}
+
+    ${lib.optionalString withGui ''
+      mkdir -p $out/share/applications
+      ln -s ${
+        makeDesktopItem {
+          name = "insta360link";
+          exec = "insta360linkgui";
+          icon = "camera-web";
+          desktopName = "Insta360 Link Controller";
+          categories = [
+            "AudioVideo"
+            "Recorder"
+          ];
+        }
+      }/share/applications/* $out/share/applications
+    ''}
+
+    mkdir -p $out/etc/udev/rules.d
+    mv 99-insta360-link.rules $out/etc/udev/rules.d
+  '';
+
+  meta = {
+    homepage = "https://github.com/vrwallace/Insta360-Link-1-and-2-Controller-for-Linux";
+    description = "Insta360 Link 1 and 2 Controller for Linux";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kip93 ];
+    platforms = lib.platforms.linux;
+    mainProgram = if withGui then "insta360linkgui" else "linkctl";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3fcedcef451..487fd4ed9ef7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8072,6 +8072,9 @@ with pkgs;
     callPackages ../applications/graphics/inkscape/extensions.nix { }
   );
 
+  insta360link-cli = insta360link.override { withGui = false; };
+  insta360link-gui = insta360link.override { withGui = true; };
+
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
   inherit (callPackage ../applications/networking/cluster/k3s { })
