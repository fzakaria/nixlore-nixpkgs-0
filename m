From: "rsahwe" <rsahwe@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] piskel: init at 0.15.2-SNAPSHOT-unstable-2026-04-09
Date: Mon, 13 Apr 2026 18:22:45 +0000
Message-ID: <509659.patch.dc94bc1059a6@nixpkgs.nixlore.dev>
In-Reply-To: <509659@nixpkgs.nixlore.dev>
References: <509659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509659/commits/dc94bc1059a6d1a94364c3524c98445842aecfab
X-GitHub-Login: rsahwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piskel/package.nix | 70 ++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/pi/piskel/package.nix

diff --git a/pkgs/by-name/pi/piskel/package.nix b/pkgs/by-name/pi/piskel/package.nix
new file mode 100644
index 000000000000..ef95c4c1bd8d
--- /dev/null
+++ b/pkgs/by-name/pi/piskel/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  makeDesktopItem,
+  makeWrapper,
+
+  nwjs,
+}:
+
+let
+  desktopItem = makeDesktopItem {
+    desktopName = "Piskel";
+    comment = "Easy-to-use sprite editor";
+    name = "piskel";
+    exec = "piskel";
+    icon = "piskel";
+    terminal = false;
+    categories = [ "Graphics" ];
+  };
+in
+buildNpmPackage rec {
+  pname = "piskel";
+  # Newest version is 0.15.0 and is years old already (also doesn't build correctly)
+  version = "0.15.2-SNAPSHOT-unstable-2026-04-09";
+
+  src = fetchFromGitHub {
+    owner = "piskelapp";
+    repo = "piskel";
+    rev = "a6b9c02daefceb10093f71e92d52d16920ccb16e";
+    hash = "sha256-AorkV1mqZJ9coRMRCCdYIdAwhedrBRG8GR7Y0/zPPHo=";
+  };
+  npmDepsHash = "sha256-tu0A5Xcz2V12pRF0LxHA48czkPR/0SslA3SEGdhdqMQ=";
+
+  env = {
+    "PUPPETEER_SKIP_DOWNLOAD" = "1";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/site/dest/
+
+    cp -r dest/prod $out/site/dest/
+    cp package.json $out/site/
+
+    install -Dm644 ${desktopItem}/share/applications/piskel.desktop -t $out/share/applications
+    install -Dm644 src/logo.png $out/share/icons/hicolor/64x64/apps/piskel.png
+
+    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} \
+      --add-flags $out/site
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Easy-to-use sprite editor";
+    homepage = "https://github.com/piskelapp/piskel";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      rsahwe
+    ];
+    mainProgram = "piskel";
+    platforms = nwjs.meta.platforms;
+  };
+
+  __structuredAttrs = true;
+}
