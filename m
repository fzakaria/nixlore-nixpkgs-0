From: "whyshouldibother" <113842019+whyshouldibother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] speakoflow: init at 1.0.2
Date: Thu, 30 Jul 2026 16:21:34 +0000
Message-ID: <547446.patch.346010ecd928@nixpkgs.nixlore.dev>
In-Reply-To: <547446@nixpkgs.nixlore.dev>
References: <547446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547446/commits/346010ecd928525317764b050ed220ae2c350c6f
X-GitHub-Login: whyshouldibother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakoflow/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/sp/speakoflow/package.nix

diff --git a/pkgs/by-name/sp/speakoflow/package.nix b/pkgs/by-name/sp/speakoflow/package.nix
new file mode 100644
index 000000000000..3840f9658297
--- /dev/null
+++ b/pkgs/by-name/sp/speakoflow/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  desktop-file-utils,
+}:
+
+let
+  pname = "speakoflow";
+  version = "1.0.2";
+
+  #fetch the appimage
+  src = fetchurl {
+    url = "https://github.com/AbhishekBarali/SpeakoFlow/releases/download/v${version}/SpeakoFlow_${version}_amd64.AppImage";
+    hash = "sha256-x/o2GQnwdqt83UWoBp/zS4TVTkHTtaZILFrPF4V4yeY=";
+  };
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  nativeBuildInputs = [ desktop-file-utils ];
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+
+    cp -r ${appimageContents}/usr/share/icons $out/share/
+
+    desktop-file-install \
+      --dir=$out/share/applications \
+      ${appimageContents}/usr/share/applications/SpeakoFlow.desktop
+  '';
+  meta = with lib; {
+    description = "A free, open-source, local-first voice-to-text desktop application with offline speech recognition, AI-assisted writing, speech cleanup, translation, and a system-wide voice assistant.";
+    homepage = "https://speakoflow.com";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "speakoflow";
+  };
+}
