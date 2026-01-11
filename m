From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-plugin-countdown: init at 2.1.1
Date: Sun, 11 Jan 2026 14:53:56 +0000
Message-ID: <479047.patch.3a677477faa3@nixpkgs.nixlore.dev>
In-Reply-To: <479047@nixpkgs.nixlore.dev>
References: <479047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479047/commits/3a677477faa33cffb8addbb7d25071b1c70519d9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  2 +
 .../plugins/obs-plugin-countdown.nix          | 43 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 5eeb4b7d0c90..91a0459854bf 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -64,6 +64,8 @@
 
   obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix { };
 
+  obs-plugin-countdown = qt6Packages.callPackage ./obs-plugin-countdown.nix { };
+
   obs-recursion-effect = callPackage ./obs-recursion-effect.nix { };
 
   obs-replay-source = qt6Packages.callPackage ./obs-replay-source.nix { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
new file mode 100644
index 000000000000..73502bb921bd
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  cmake,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-plugin-countdown";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "ashmanix";
+    repo = "obs-plugin-countdown";
+    tag = finalAttrs.version;
+    hash = "sha256-rDs+X2eH8aUUH6phEo/pelUY1mHnnJNc6mqcT/lT+6c=";
+  };
+
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  postInstall = ''
+    rm -rf "$out/obs-plugins" "$out/data"
+  '';
+
+  meta = {
+    description = "OBS plugin that creates countdown timers";
+    homepage = "https://github.com/ashmanix/obs-plugin-countdown";
+    changelog = "https://github.com/ashmanix/obs-plugin-countdown/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.linux;
+  };
+})
