From: "Julius Kreutz" <julius@kreutz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hayase: init at 6.4.38
Date: Fri, 28 Nov 2025 15:03:23 +0000
Message-ID: <465960.patch.5da51f070c81@nixpkgs.nixlore.dev>
In-Reply-To: <465960@nixpkgs.nixlore.dev>
References: <465960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465960/commits/5da51f070c814c01334308b141600ba507382d42
X-GitHub-Login: juliuskreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayase/darwin.nix  | 37 +++++++++++++++++++++
 pkgs/by-name/ha/hayase/linux.nix   | 29 +++++++++++++++++
 pkgs/by-name/ha/hayase/package.nix | 52 ++++++++++++++++++++++++++++++
 3 files changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/ha/hayase/darwin.nix
 create mode 100644 pkgs/by-name/ha/hayase/linux.nix
 create mode 100644 pkgs/by-name/ha/hayase/package.nix

diff --git a/pkgs/by-name/ha/hayase/darwin.nix b/pkgs/by-name/ha/hayase/darwin.nix
new file mode 100644
index 000000000000..a764482999d8
--- /dev/null
+++ b/pkgs/by-name/ha/hayase/darwin.nix
@@ -0,0 +1,37 @@
+{
+  stdenvNoCC,
+  _7zz,
+  makeWrapper,
+
+  pname,
+  version,
+  src,
+  meta,
+  passthru,
+}:
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    passthru
+    ;
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    _7zz
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,Applications}
+    cp -r Hayase.app $out/Applications/
+    makeWrapper $out/Applications/Hayase.app/Contents/MacOS/Hayase $out/bin/hayase
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/ha/hayase/linux.nix b/pkgs/by-name/ha/hayase/linux.nix
new file mode 100644
index 000000000000..d34082e36ea5
--- /dev/null
+++ b/pkgs/by-name/ha/hayase/linux.nix
@@ -0,0 +1,29 @@
+{
+  appimageTools,
+
+  pname,
+  version,
+  src,
+  meta,
+  passthru,
+}:
+let
+  extracted = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit
+    pname
+    version
+    src
+    meta
+    passthru
+    ;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    cp -r ${extracted}/usr/share/icons $out/share/
+    cp ${extracted}/hayase.desktop $out/share/applications/
+    substituteInPlace $out/share/applications/hayase.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=hayase'
+  '';
+}
diff --git a/pkgs/by-name/ha/hayase/package.nix b/pkgs/by-name/ha/hayase/package.nix
new file mode 100644
index 000000000000..e3ef3573017d
--- /dev/null
+++ b/pkgs/by-name/ha/hayase/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  lib,
+  nix-update-script,
+  callPackage,
+}:
+let
+  pname = "hayase";
+  version = "6.4.38";
+  src =
+    if stdenvNoCC.hostPlatform.isDarwin then
+      fetchurl {
+        url = "https://github.com/hayase-app/docs/releases/download/v${version}/mac-hayase-${version}-mac.dmg";
+        hash = "sha256-B2gAM2zPCBpsLCct/FND5wP7V/sbE+T171qze1teM5o=";
+      }
+    else
+      fetchurl {
+        url = "https://github.com/hayase-app/docs/releases/download/v${version}/linux-hayase-${version}-linux.AppImage";
+        hash = "sha256-Pu8Orfeiwd9QJFHgIa119WR/45cND64asz9KjU11W+k=";
+      };
+  meta = {
+    description = "Stream anime torrents instantly, real-time with no waiting for downloads to finish! 🍿";
+    homepage = "https://hayase.watch/";
+    license = lib.licenses.bsl11;
+    maintainers = [ lib.maintainers.juliuskreutz ];
+    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "hayase";
+  };
+  passthru.updateScript = nix-update-script { };
+in
+if stdenvNoCC.hostPlatform.isDarwin then
+  callPackage ./darwin.nix {
+    inherit
+      pname
+      version
+      src
+      meta
+      passthru
+      ;
+  }
+else
+  callPackage ./linux.nix {
+    inherit
+      pname
+      version
+      src
+      meta
+      passthru
+      ;
+  }
