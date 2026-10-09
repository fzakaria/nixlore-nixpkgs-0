From: "emposium-release" <support@emposium.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emposium: init at 0.6.2
Date: Fri, 09 Oct 2026 21:05:38 +0000
Message-ID: <572245.patch.2afa8b025ee3@nixpkgs.nixlore.dev>
In-Reply-To: <572245@nixpkgs.nixlore.dev>
References: <572245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572245/commits/2afa8b025ee3af23164b551a73c57a9b7a3c0467
X-GitHub-Login: amanomasato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  5 +++
 pkgs/by-name/em/emposium/package.nix | 65 ++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/em/emposium/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2541d0b77337..94d6a61594a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -61,6 +61,11 @@
    file located in the root of the Nixpkgs repo.
 */
 {
+  amanomasato = {
+    name = "amanomasato";
+    github = "amanomasato";
+    githubId = 69809826;
+  };
   # keep-sorted start case=no numeric=no block=yes
 
   "3mp3ri0r" = {
diff --git a/pkgs/by-name/em/emposium/package.nix b/pkgs/by-name/em/emposium/package.nix
new file mode 100644
index 000000000000..6586ee7cb3dc
--- /dev/null
+++ b/pkgs/by-name/em/emposium/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  dbus,
+  gtk3,
+  webkitgtk_4_1,
+  libayatana-appindicator,
+  glib-networking,
+  gst_all_1,
+}:
+stdenv.mkDerivation {
+  pname = "emposium";
+  version = "0.6.2";
+  src = fetchurl {
+    name = "emposium-0.6.2-linux-x86_64.tar.gz";
+    url = "https://api.emposium.ru/v1/releases/0.6.2/downloads/linux-tar";
+    sha256 = "941d4ac426cb09d9b5dbe35ef8b734bae45241a99efcfdb3a92cdec5a7762b58";
+  };
+  dontBuild = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    stdenv.cc.cc.lib
+    dbus
+    gtk3
+    webkitgtk_4_1
+    libayatana-appindicator
+    glib-networking
+  ]
+  ++ (with gst_all_1; [
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-libav
+  ]);
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/emposium $out/bin/emposium
+    install -Dm644 ru.emposium.app.desktop $out/share/applications/ru.emposium.app.desktop
+    sed -i 's/^Exec=.*/Exec=emposium %U/' $out/share/applications/ru.emposium.app.desktop
+    install -Dm644 emposium.png $out/share/icons/hicolor/256x256/apps/ru.emposium.app.png
+    install -Dm644 LICENSE $out/share/licenses/emposium/LICENSE
+    install -Dm644 THIRD-PARTY-NOTICES.txt $out/lib/emposium/THIRD-PARTY-NOTICES.txt
+    mkdir -p $out/share/licenses/emposium
+    ln -s $out/lib/emposium/THIRD-PARTY-NOTICES.txt $out/share/licenses/emposium/THIRD-PARTY-NOTICES.txt
+    runHook postInstall
+  '';
+  preFixup = "gappsWrapperArgs+=(--set EMPOSIUM_MANAGED_INSTALL 1)";
+  meta = {
+    description = "Anime, manga and community in one application";
+    homepage = "https://emposium.ru";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.amanomasato ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "emposium";
+  };
+}
