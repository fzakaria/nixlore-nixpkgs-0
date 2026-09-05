From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] kdePackages.aeroshell-uac-polkit-agent: init at 6.7.0-unstable-2026-06-20
Date: Sat, 05 Sep 2026 10:45:41 +0000
Message-ID: <560156.patch.ad4a05f961e3@nixpkgs.nixlore.dev>
In-Reply-To: <560156@nixpkgs.nixlore.dev>
References: <560156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560156/commits/ad4a05f961e347c42da8349e0354ae112a9c3d8d
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../aeroshell-uac-polkit-agent/default.nix    | 89 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/kde/third-party/aeroshell-uac-polkit-agent/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index f370f27439d4..59a8c96d37b8 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -92,6 +92,7 @@ let
         pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt { };
 
         aeroshell-kwin-components = self.callPackage ./third-party/aeroshell-kwin-components { };
+        aeroshell-uac-polkit-agent = self.callPackage ./third-party/aeroshell-uac-polkit-agent { };
         aerothemeplasma = self.callPackage ./third-party/aerothemeplasma { };
         aerothemeplasma-icons = self.callPackage ./third-party/aerothemeplasma-icons { };
         aerothemeplasma-sounds = self.callPackage ./third-party/aerothemeplasma-sounds { };
diff --git a/pkgs/kde/third-party/aeroshell-uac-polkit-agent/default.nix b/pkgs/kde/third-party/aeroshell-uac-polkit-agent/default.nix
new file mode 100644
index 000000000000..b532f3fb0d48
--- /dev/null
+++ b/pkgs/kde/third-party/aeroshell-uac-polkit-agent/default.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  extra-cmake-modules,
+  kconfig,
+  kcoreaddons,
+  kcrash,
+  kdbusaddons,
+  ki18n,
+  kirigami,
+  kirigami-addons,
+  knotifications,
+  ksvg,
+  kwindowsystem,
+  nix-update-script,
+  polkit-kde-agent-1,
+  polkit-qt-1,
+  qtbase,
+  qtdeclarative,
+  qtmultimedia,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aeroshell-uac-polkit-agent";
+  version = "6.7.0-unstable-2026-06-20";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitgud.io";
+    owner = "aeroshell";
+    repo = "uac-polkit-agent";
+    rev = "d8c2262f5a12fe1a53560e70414b9312b91d84bb";
+    hash = "sha256-SltZEKT8CvCWirx00b3ZjCWv8Smc/AEppTuXhXVKQts=";
+  };
+
+  postPatch = ''
+    substituteInPlace uac-polkit-agent.conf.in \
+      --replace-fail "@KDE_INSTALL_FULL_LIBEXECDIR@/polkit-kde-authentication-agent-1" \
+        "${polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kconfig
+    kcoreaddons
+    kcrash
+    kdbusaddons
+    ki18n
+    kirigami
+    kirigami-addons
+    knotifications
+    ksvg
+    kwindowsystem
+    polkit-qt-1
+    qtbase
+    qtdeclarative
+    qtmultimedia
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/systemd/user
+    mv $out/etc/systemd/user/plasma-polkit-agent.service.d $out/share/systemd/user/
+    rmdir $out/etc/systemd/user $out/etc/systemd
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=Plasma/${lib.versions.majorMinor finalAttrs.version}" ];
+  };
+
+  meta = {
+    description = "UAC Polkit Agent is an alternative frontend designed to look like the User Account Control dialog on Windows Vista and 7";
+    homepage = "https://gitgud.io/aeroshell/uac-polkit-agent";
+    license = with lib.licenses; [
+      cc0
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ aaravrav ];
+    platforms = lib.platforms.linux;
+  };
+})
