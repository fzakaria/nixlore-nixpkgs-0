From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ktailctl: migrate to by-name
Date: Sat, 04 Oct 2025 16:24:59 +0000
Message-ID: <448571.patch.7132a3c6e5dd@nixpkgs.nixlore.dev>
In-Reply-To: <448571@nixpkgs.nixlore.dev>
References: <448571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448571/commits/7132a3c6e5ddb0980ebfb8bbb86c083873de9c75
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ktailctl/default.nix           | 98 -------------------
 pkgs/by-name/kt/ktailctl/package.nix          | 83 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 83 insertions(+), 100 deletions(-)
 delete mode 100644 pkgs/applications/networking/ktailctl/default.nix
 create mode 100644 pkgs/by-name/kt/ktailctl/package.nix

diff --git a/pkgs/applications/networking/ktailctl/default.nix b/pkgs/applications/networking/ktailctl/default.nix
deleted file mode 100644
index aa3c56234b22..000000000000
--- a/pkgs/applications/networking/ktailctl/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  buildGo124Module,
-  cmake,
-  extra-cmake-modules,
-  fetchFromGitHub,
-  git,
-  go_1_24,
-  kconfig,
-  kcoreaddons,
-  kdbusaddons,
-  kguiaddons,
-  ki18n,
-  kirigami,
-  kirigami-addons,
-  knotifications,
-  kwindowsystem,
-  lib,
-  nlohmann_json,
-  qqc2-desktop-style,
-  qtbase,
-  qtdeclarative,
-  qtsvg,
-  qtwayland,
-  stdenv,
-  wrapQtAppsHook,
-}:
-
-let
-  version = "0.21.2";
-
-  src = fetchFromGitHub {
-    owner = "f-koehler";
-    repo = "KTailctl";
-    rev = "v${version}";
-    hash = "sha256-CP5ivqhYVCotsL6e9eV9L1OGr2W+vNHJOq8hMYj7g/o=";
-  };
-
-  goDeps =
-    (buildGo124Module {
-      pname = "ktailctl-go-wrapper";
-      inherit src version;
-      modRoot = "src/wrapper";
-      vendorHash = "sha256-uZydTufEpGKbX3T3Zm4WTU2ZZNhC6oHSb/sHPM4ekmQ=";
-    }).goModules;
-in
-stdenv.mkDerivation {
-  pname = "ktailctl";
-  inherit version src;
-
-  postPatch = ''
-    cp -r --reflink=auto ${goDeps} src/wrapper/vendor
-  '';
-
-  # needed for go build to work
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
-  cmakeFlags = [
-    # actually just disables Go vendoring updates
-    "-DKTAILCTL_FLATPAK_BUILD=ON"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    git
-    go_1_24
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kconfig
-    kcoreaddons
-    kdbusaddons
-    kguiaddons
-    ki18n
-    kirigami
-    kirigami-addons
-    knotifications
-    kwindowsystem
-    nlohmann_json
-    qqc2-desktop-style
-    qtbase
-    qtdeclarative
-    qtsvg
-    qtwayland
-  ];
-
-  meta = with lib; {
-    description = "GUI to monitor and manage Tailscale on your Linux desktop";
-    homepage = "https://github.com/f-koehler/KTailctl";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ k900 ];
-    mainProgram = "ktailctl";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/kt/ktailctl/package.nix b/pkgs/by-name/kt/ktailctl/package.nix
new file mode 100644
index 000000000000..26207bd9d4de
--- /dev/null
+++ b/pkgs/by-name/kt/ktailctl/package.nix
@@ -0,0 +1,83 @@
+{
+  buildGo124Module,
+  cmake,
+  fetchFromGitHub,
+  git,
+  go_1_24,
+  lib,
+  nlohmann_json,
+  stdenv,
+  kdePackages,
+}:
+
+let
+  version = "0.21.2";
+
+  src = fetchFromGitHub {
+    owner = "f-koehler";
+    repo = "KTailctl";
+    rev = "v${version}";
+    hash = "sha256-CP5ivqhYVCotsL6e9eV9L1OGr2W+vNHJOq8hMYj7g/o=";
+  };
+
+  goDeps =
+    (buildGo124Module {
+      pname = "ktailctl-go-wrapper";
+      inherit src version;
+      modRoot = "src/wrapper";
+      vendorHash = "sha256-uZydTufEpGKbX3T3Zm4WTU2ZZNhC6oHSb/sHPM4ekmQ=";
+    }).goModules;
+in
+stdenv.mkDerivation {
+  pname = "ktailctl";
+  inherit version src;
+
+  postPatch = ''
+    cp -r --reflink=auto ${goDeps} src/wrapper/vendor
+  '';
+
+  # needed for go build to work
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
+  cmakeFlags = [
+    # actually just disables Go vendoring updates
+    "-DKTAILCTL_FLATPAK_BUILD=ON"
+  ];
+
+  nativeBuildInputs = with kdePackages; [
+    cmake
+    extra-cmake-modules
+    git
+    go_1_24
+    wrapQtAppsHook
+  ];
+
+  buildInputs = with kdePackages; [
+    kconfig
+    kcoreaddons
+    kdbusaddons
+    kguiaddons
+    ki18n
+    kirigami
+    kirigami-addons
+    knotifications
+    kwindowsystem
+    nlohmann_json
+    qqc2-desktop-style
+    qtbase
+    qtdeclarative
+    qtsvg
+    qtwayland
+  ];
+
+  meta = with lib; {
+    description = "GUI to monitor and manage Tailscale on your Linux desktop";
+    homepage = "https://github.com/f-koehler/KTailctl";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ k900 ];
+    mainProgram = "ktailctl";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97e2ef853014..2dc5f94801ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3380,8 +3380,6 @@ with pkgs;
 
   node2nix = nodePackages.node2nix;
 
-  ktailctl = kdePackages.callPackage ../applications/networking/ktailctl { };
-
   ldapdomaindump = with python3Packages; toPythonApplication ldapdomaindump;
 
   leanblueprint = with python3Packages; toPythonApplication leanblueprint;
