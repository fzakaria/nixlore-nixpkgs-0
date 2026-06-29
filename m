From: "Gabriel Garnica" <base@gbr.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] helium: init at 0.13.6.1
Date: Mon, 29 Jun 2026 19:40:16 +0000
Message-ID: <536771.patch.3f07ec65984c@nixpkgs.nixlore.dev>
In-Reply-To: <536771@nixpkgs.nixlore.dev>
References: <536771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536771/commits/3f07ec65984ca6bc724733fa2f98bcc1f4c7495f
X-GitHub-Login: garnicag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++
 pkgs/by-name/he/helium/package.nix | 47 ++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/he/helium/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 115673728d0b..81f32d775474 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13866,6 +13866,12 @@
     githubId = 2469618;
     name = "Junji Hashimoto";
   };
+  jupiterscope = {
+    name = "JupiterScope";
+    email = "base@gbr.pw";
+    github = "garnicag";
+    githubId = 13151940;
+  };
   jurraca = {
     email = "julienu@pm.me";
     github = "jurraca";
diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
new file mode 100644
index 000000000000..ff2e0a3b2795
--- /dev/null
+++ b/pkgs/by-name/he/helium/package.nix
@@ -0,0 +1,47 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  nix-update-script,
+}:
+let.
+  pname = "helium";
+  version = "0.13.6.1";
+
+  src = fetchurl {
+    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64.AppImage";
+    hash = "sha256-ZcZo/vFXWrZjuPjIt2MYbsxs4LU7NvpB3I6mrPzAJjE=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [ ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/*.desktop -t $out/share/applications
+    if [ -d ${appimageContents}/usr/share/icons ]; then
+      cp -r ${appimageContents}/usr/share/icons $out/share/
+    fi
+    substituteInPlace $out/share/applications/*.desktop \
+      --replace-quiet 'Exec=AppRun' 'Exec=helium'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Private, fast, and honest Chromium-based web browser";
+    longDescription = ''
+      Helium is a Chromium-based browser focused on privacy: best privacy by
+      default, unbiased ad-blocking, and no bloat. Fully open source.
+    '';
+    homepage = "https://helium.computer/";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "helium";
+    maintainers = with lib.maintainers; [ jupiterscope ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
