From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pelton: init at 2026.4.1
Date: Sat, 19 Sep 2026 06:32:50 +0000
Message-ID: <564798.patch.8491cad361f9@nixpkgs.nixlore.dev>
In-Reply-To: <564798@nixpkgs.nixlore.dev>
References: <564798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564798/commits/8491cad361f982387af66f100a2f6dc1460b2688
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelton/package.nix | 113 +++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/pe/pelton/package.nix

diff --git a/pkgs/by-name/pe/pelton/package.nix b/pkgs/by-name/pe/pelton/package.nix
new file mode 100644
index 000000000000..d03b453f68e8
--- /dev/null
+++ b/pkgs/by-name/pe/pelton/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
+  nodejs_22,
+  wails,
+  pkg-config,
+  sysctl,
+  gtk3,
+  webkitgtk_4_1,
+  glib-networking,
+  gsettings-desktop-schemas,
+  wrapGAppsHook3,
+  copyDesktopItems,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pelton";
+  version = "2026.4.1";
+
+  src = fetchFromGitHub {
+    owner = "peltonapp";
+    repo = "Pelton";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Lv5CHfKSA7GpVFZ56BNvxoFMTsZmlFk+RxzVl3asSeA=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-15fh1ZthbMVdmpl6EimKMrLUH0tLeu5hRHBTTPg+I8k=";
+
+  env.pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-cC2VIAels6+/3xA+V3ueFyoatLOUZKwxUCoOheM6rtA=";
+  };
+  env.pnpmRoot = "frontend";
+
+  postPatch = ''
+    substituteInPlace wails.json \
+      --replace-fail '"productVersion": "0.0.0"' '"productVersion": "${finalAttrs.version}"'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    pnpmConfigHook
+    pnpm_10
+    nodejs_22
+    wails
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook3
+    copyDesktopItems
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin sysctl;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    gtk3
+    webkitgtk_4_1
+    glib-networking
+    gsettings-desktop-schemas
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    wails build -m -trimpath -skipbindings \
+      ${lib.optionalString stdenv.hostPlatform.isLinux "-tags webkit2_41"} \
+      -ldflags "-X main.version=v${finalAttrs.version}" -o pelton
+    runHook postBuild
+  '';
+
+  # The upstream suite includes integration tests requiring network access.
+  doCheck = false;
+
+  desktopItems = [ "build/linux/pelton.desktop" ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm755 build/bin/pelton $out/bin/pelton
+    install -Dm644 build/linux/pelton.metainfo.xml $out/share/metainfo/pelton.metainfo.xml
+    install -Dm644 build/icons/pelton-512.png $out/share/icons/hicolor/512x512/apps/pelton.png
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications $out/bin
+    cp -R build/bin/Pelton.app $out/Applications/
+    cp DISCLAIMER.md $out/Applications/Pelton.app/Contents/Resources/
+    ln -s $out/Applications/Pelton.app/Contents/MacOS/pelton $out/bin/pelton
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Privacy-focused desktop email client";
+    homepage = "https://pelton.app/";
+    changelog = "https://github.com/peltonapp/Pelton/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "pelton";
+    maintainers = with lib.maintainers; [ agarmu ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
