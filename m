From: "Jordan Christensen" <thebigjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raiderio-client: init at 6.0.4
Date: Sun, 20 Sep 2026 04:03:17 +0000
Message-ID: <565124.patch.2c762731b3c3@nixpkgs.nixlore.dev>
In-Reply-To: <565124@nixpkgs.nixlore.dev>
References: <565124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565124/commits/2c762731b3c324552ff43be8e6661d9fd9004538
X-GitHub-Login: thebigjc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 ++
 pkgs/by-name/ra/raiderio-client/package.nix | 66 +++++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ra/raiderio-client/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3fe070afc4f0..a394ce4796ea 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28853,6 +28853,12 @@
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
diff --git a/pkgs/by-name/ra/raiderio-client/package.nix b/pkgs/by-name/ra/raiderio-client/package.nix
new file mode 100644
index 000000000000..82d8f2271bb4
--- /dev/null
+++ b/pkgs/by-name/ra/raiderio-client/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+  nix-update-script,
+}:
+
+let
+  pname = "raiderio-client";
+  version = "6.0.4";
+
+  sources = {
+    x86_64-linux = {
+      arch = "x86_64";
+      hash = "sha256-gWTkiuexMe79AwJ2aQSMzo5C89ONmhsstKEOVm2Z0o8=";
+    };
+    aarch64-linux = {
+      arch = "arm64";
+      hash = "sha256-bPwm7lfYxUVEDL5DTQvhLC4+p7b/bKuEwNc95vYs+yc=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");
+
+  src = fetchurl {
+    url = "https://github.com/RaiderIO/raiderio-client-builds/releases/download/v${version}/RaiderIO_Installer_Linux_${source.arch}.AppImage";
+    inherit (source) hash;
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
+    install -m 444 -D ${appimageContents}/io.raider.client.desktop $out/share/applications/io.raider.client.desktop
+    substituteInPlace $out/share/applications/io.raider.client.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=raiderio-client --no-sandbox %U'
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/scalable/apps/raiderio-client.svg $out/share/icons/hicolor/scalable/apps/raiderio-client.svg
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
+    description = "RaiderIO Desktop Client for World of Warcraft";
+    homepage = "https://raider.io";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ thebigjc ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "raiderio-client";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
