From: "kaanreal" <kaan.cat@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] henkan: init at 1.6.1
Date: Sat, 29 Aug 2026 20:44:41 +0000
Message-ID: <557821.patch.7f81ca8639c4@nixpkgs.nixlore.dev>
In-Reply-To: <557821@nixpkgs.nixlore.dev>
References: <557821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557821/commits/7f81ca8639c4343f499d4cbd0ec363311bcc1c18
X-GitHub-Login: kaanreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  5 ++++
 pkgs/by-name/he/henkan/package.nix | 41 ++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/he/henkan/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 50101b693cac..666bec76c734 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14506,6 +14506,11 @@
     githubId = 386765;
     matrix = "@k900:0upti.me";
   };
+  kaanreal = {
+    name = "Kaan";
+    github = "kaanreal";
+    githubId = 167336594;
+  };
   kaasboteram = {
     name = "Luuk Machielse";
     github = "kaasboteram";
diff --git a/pkgs/by-name/he/henkan/package.nix b/pkgs/by-name/he/henkan/package.nix
new file mode 100644
index 000000000000..5839ff313a10
--- /dev/null
+++ b/pkgs/by-name/he/henkan/package.nix
@@ -0,0 +1,41 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}:
+
+let
+  pname = "henkan";
+  version = "1.6.1";
+  src = fetchurl {
+    url = "https://github.com/kaanreal/henkan/releases/download/v${version}/Henkan-v${version}-linux.AppImage";
+    hash = "sha256-T3zOuSM8daRFW3I/kVIDRuGHo02AP+Fn9axWrNi54cQ=";
+  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm644 ${appimageContents}/usr/share/applications/Henkan.desktop \
+      $out/share/applications/henkan.desktop
+    substituteInPlace $out/share/applications/henkan.desktop \
+      --replace-fail "Exec=henkan" "Exec=$out/bin/henkan"
+
+    for icon in ${appimageContents}/usr/share/icons/hicolor/*/apps/henkan.png; do
+      destination="''${icon#${appimageContents}/}"
+      install -Dm644 "$icon" "$out/$destination"
+    done
+  '';
+
+  meta = {
+    description = "osu!mania to Etterna and StepMania converter";
+    homepage = "https://henkan.kaanreal.me/";
+    downloadPage = "https://github.com/kaanreal/henkan/releases";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "henkan";
+    maintainers = with lib.maintainers; [ kaanreal ];
+  };
+}
