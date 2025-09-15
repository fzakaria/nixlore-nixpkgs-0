From: "EntranceJew" <EntranceJew@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plasma-applet-resources-monitor: init at 3.1.1
Date: Mon, 15 Sep 2025 04:33:26 +0000
Message-ID: <443059.patch.72e40c6b5199@nixpkgs.nixlore.dev>
In-Reply-To: <443059@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059/commits/72e40c6b51999f4e86cd7061f4fe84a2a1d6ff55
X-GitHub-Login: EntranceJew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 .../package.nix                               | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix

diff --git a/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix b/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
new file mode 100644
index 000000000000..e094b32219ee
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasma-applet-resources-monitor";
+  version = "3.1.1";
+
+  src = fetchFromGitHub {
+    owner = "orblazer";
+    repo = "plasma-applet-resources-monitor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-du38PM5kLiBWwEvli8mfUGTfMGqdS86CkMttTepMhFk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.libplasma
+    kdePackages.libksysguard
+    kdePackages.kdeplasma-addons
+  ];
+
+  meta = {
+    description = "Resources monitor - Plasma 6 widget";
+    longDescription = ''
+      Plasmoid for monitoring CPU, memory, network traffic, GPUs and disks IO.
+    '';
+    license = lib.licenses.gpl3Only; # TODO: gpl3Plus established in e60aa0168c39d8470631714924ccce653f8a75c2
+    homepage = "https://github.com/orblazer/plasma-applet-resources-monitor/";
+    maintainers = with lib.maintainers; [ EntranceJew ];
+    inherit (kdePackages.kwindowsystem.meta) platforms;
+  };
+})
