From: "Jordan Christensen" <thebigjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archon: init at 9.6.43
Date: Sun, 13 Sep 2026 19:25:01 +0000
Message-ID: <562990.patch.77406d770648@nixpkgs.nixlore.dev>
In-Reply-To: <562990@nixpkgs.nixlore.dev>
References: <562990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562990/commits/77406d770648160bdfa7460787a4afaafc131980
X-GitHub-Login: thebigjc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++
 pkgs/by-name/ar/archon/package.nix | 47 ++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ar/archon/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6c00b8b06f14..9bbf81a79d2d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28810,6 +28810,12 @@
     githubId = 19289296;
     keys = [ { fingerprint = "6C9E EFC5 1AE0 0131 78DE  B9C8 68FF FB1E C187 88CA"; } ];
   };
+  thebigjc = {
+    email = "thebigjc@gmail.com";
+    github = "thebigjc";
+    githubId = 311085;
+    name = "Jordan Christensen";
+  };
   TheBrainScrambler = {
     email = "esthromeris@riseup.net";
     github = "TheBrainScrambler";
diff --git a/pkgs/by-name/ar/archon/package.nix b/pkgs/by-name/ar/archon/package.nix
new file mode 100644
index 000000000000..659036944b5a
--- /dev/null
+++ b/pkgs/by-name/ar/archon/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  nix-update-script,
+}:
+
+let
+  pname = "archon";
+  version = "9.6.43";
+
+  src = fetchurl {
+    url = "https://github.com/RPGLogs/Uploaders-archon/releases/download/v${version}/archon-v${version}.AppImage";
+    hash = "sha256-hpSuaz6+akvN4QzyHth2eW/6PHgcDjBKJDnIbZGg8HQ=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/archon.desktop $out/share/applications/archon.desktop
+    substituteInPlace $out/share/applications/archon.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=archon --no-sandbox %U'
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/archon.png $out/share/icons/hicolor/512x512/apps/archon.png
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(.*)$"
+    ];
+  };
+
+  meta = {
+    description = "Archon Desktop App for World of Warcraft";
+    homepage = "https://www.archon.gg";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ thebigjc ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "archon";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
