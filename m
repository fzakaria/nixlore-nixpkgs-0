From: "ASGPIPO" <kuandepuqian@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zcode: init at 3.11.2
Date: Sun, 06 Sep 2026 01:57:41 +0000
Message-ID: <560391.patch.ce20fa97391c@nixpkgs.nixlore.dev>
In-Reply-To: <560391@nixpkgs.nixlore.dev>
References: <560391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560391/commits/ce20fa97391cd239ee1169a3ebef6a31392a4685
X-GitHub-Login: ASGPIPO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |   6 ++
 pkgs/by-name/zc/zcode/package.nix | 137 ++++++++++++++++++++++++++++++
 2 files changed, 143 insertions(+)
 create mode 100644 pkgs/by-name/zc/zcode/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c91176954426..57792a4e86bb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2574,6 +2574,12 @@
     githubId = 91414737;
     keys = [ { fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F"; } ];
   };
+  asgpipo = {
+    name = "ASGPIPO";
+    email = "kuandepuqian@protonmail.com";
+    github = "ASGPIPO";
+    githubId = 146902144;
+  };
   ashalkhakov = {
     email = "artyom.shalkhakov@gmail.com";
     github = "ashalkhakov";
diff --git a/pkgs/by-name/zc/zcode/package.nix b/pkgs/by-name/zc/zcode/package.nix
new file mode 100644
index 000000000000..f34523299190
--- /dev/null
+++ b/pkgs/by-name/zc/zcode/package.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  makeShellWrapper,
+  wrapGAppsHook3,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libGL,
+  libdrm,
+  libgbm,
+  libx11,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libxkbcommon,
+  libxshmfence,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  systemd,
+}:
+
+let
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://cdn-zcode.z.ai/zcode/electron/releases/3.11.2/linux-x64/ZCode-3.11.2-linux-x64.deb";
+      hash = "sha256-fRO4OGMTAs9h4bgEDLZ/NJ7CNWZ5WJfxdGQyxcXXfVs=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://cdn-zcode.z.ai/zcode/electron/releases/3.11.2/linux-arm64/ZCode-3.11.2-linux-arm64.deb";
+      hash = "sha256-3jFIe5eq3hNlvb8cOhYkM2zRY9uJlkFqT4lG9JHu7bA=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zcode";
+  version = "3.11.2";
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeShellWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    libGL
+    libdrm
+    libgbm
+    libx11
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxkbcommon
+    libxshmfence
+    mesa
+    nspr
+    nss
+    pango
+    systemd
+  ];
+
+  # deb 内 chrome-sandbox 是 setuid 二进制，dpkg -x 会因权限失败，
+  # 对齐 feishu 包：--fsys-tarfile 走 tar 解（对齐 nixpkgs feishu 包）
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/ZCode $out/bin
+    dpkg --fsys-tarfile $src | tar --extract -C .
+    cp -r opt/ZCode/. $out/opt/ZCode/
+
+    # 主二进制：Wayland/X11 自适应 + 关闭 setuid sandbox（NixOS 无 SUID 环境）
+    makeShellWrapper $out/opt/ZCode/zcode $out/bin/zcode \
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags "--ozone-platform-hint=auto" \
+      --add-flags "--no-sandbox"
+
+    # 桌面入口 + 图标
+    mkdir -p $out/share/applications $out/share/icons/hicolor
+    cp usr/share/applications/zcode.desktop $out/share/applications/
+    substituteInPlace $out/share/applications/zcode.desktop \
+      --replace-fail /opt/ZCode/zcode zcode
+    cp -r usr/share/icons/hicolor/. $out/share/icons/hicolor/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Z.AI ZCode, official harness for GLM coding";
+    homepage = "https://zcode.z.ai";
+    downloadPage = "https://zcode.z.ai/en#all-downloads";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ asgpipo ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "zcode";
+  };
+})
