From: "Pouya Abbassi" <abbassi.pouya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-bin: init at 2.5.16
Date: Wed, 25 Nov 2026 13:31:19 +0000
Message-ID: <593067.patch.40467f14847e@nixpkgs.nixlore.dev>
In-Reply-To: <593067@nixpkgs.nixlore.dev>
References: <593067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593067/commits/40467f14847eb597ce8a81f91b7adfc1a3b54eb9
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2raya-bin/package.nix | 92 ++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/v2/v2raya-bin/package.nix

diff --git a/pkgs/by-name/v2/v2raya-bin/package.nix b/pkgs/by-name/v2/v2raya-bin/package.nix
new file mode 100644
index 000000000000..7942e8ac44e9
--- /dev/null
+++ b/pkgs/by-name/v2/v2raya-bin/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  symlinkJoin,
+  makeWrapper,
+  stdenvNoCC,
+  fetchurl,
+  fetchFromGitHub,
+  v2ray-geoip,
+  v2ray-domain-list-community,
+}:
+let
+  pname = "v2raya-bin";
+  version = "2.5.16";
+
+  src = fetchurl {
+    url = "https://github.com/v2rayA/v2rayA/releases/download/v2.5.16/v2raya_linux_x64_2.5.16";
+    hash = "sha256-YmqHuj+8yyaIUp3758h4FnHiZD5N7S0H4uDIAN+GPCw=";
+  };
+
+  coreSrc = fetchurl {
+    url = "https://github.com/v2rayA/v2rayA/releases/download/v2.5.16/v2raya_core_linux_x64_2.5.16";
+    hash = "sha256-ae3yEAXCmCVKInaSN+g0OLIrHvAB5VMuSnQ5bQ5LnZ0=";
+  };
+
+  assetsDir = symlinkJoin {
+    name = "${pname}-assets";
+    paths = [
+      v2ray-geoip
+      v2ray-domain-list-community
+    ];
+  };
+
+  desktopSrc = fetchFromGitHub {
+    owner = "v2rayA";
+    repo = "v2rayA";
+    rev = "v${version}";
+    hash = "sha256-XCFsmie9K1l6BsFehjA9+Dbsdb5mfaPWVu5cceRHysw=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    coreSrc
+    ;
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 "$src" "$out/bin/v2raya"
+    install -Dm755 "$coreSrc" "$out/bin/v2raya_core"
+
+    install -Dm644 ${desktopSrc}/install/universal/v2raya.desktop \
+      $out/share/applications/v2raya.desktop
+
+    install -Dm644 ${desktopSrc}/install/universal/v2raya.png \
+      $out/share/icons/hicolor/512x512/apps/v2raya.png
+
+    substituteInPlace $out/share/applications/v2raya.desktop \
+      --replace-fail \
+        'Icon=/usr/share/icons/hicolor/512x512/apps/v2raya.png' \
+        'Icon=v2raya'
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/v2raya \
+      --set V2RAYA_V2RAY_ASSETSDIR "${assetsDir}/share/v2ray"
+  '';
+
+  passthru.assetsDir = assetsDir;
+
+  meta = {
+    description = "Linux web GUI client of Project V which supports V2Ray, Xray, SS, SSR, Trojan and Pingtunnel";
+    homepage = "https://github.com/v2rayA/v2raya";
+    mainProgram = "v2raya";
+    license = lib.licenses.agpl3Only;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ pouya ];
+  };
+}
