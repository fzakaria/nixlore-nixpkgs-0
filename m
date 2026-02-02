From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spotiflac: init at 7.1.6
Date: Mon, 02 Feb 2026 23:18:26 +0000
Message-ID: <486412.patch.8d6269a73cd5@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412/commits/8d6269a73cd56824ff8a9bd931896baf4e64b341
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotiflac/package.nix | 113 ++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/sp/spotiflac/package.nix

diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
new file mode 100644
index 000000000000..19d5de9a7c6b
--- /dev/null
+++ b/pkgs/by-name/sp/spotiflac/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpm_10,
+  ffmpeg-headless,
+  wails,
+  glib-networking,
+  gsettings-desktop-schemas,
+  gtk3,
+  pnpmConfigHook,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  wrapGAppsHook3,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "spotiflac";
+  version = "7.1.6";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "afkarxyz";
+    repo = "SpotiFLAC";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iQBJS2IsOzamC1plkd9BGbSajY9UpomaXMJRJgQ36t4=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    pnpmConfigHook
+    pnpm_10
+    wails
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib-networking
+  ];
+
+  dontWrapGApps = true;
+
+  proxyVendor = true;
+
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  env = {
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs) pname version src;
+      sourceRoot = "${finalAttrs.src.name}/frontend";
+      pnpm = pnpm_10;
+      fetcherVersion = 3;
+      hash = "sha256-mecNGWbUATjNl1uWByxE1W1b8tfNyPIRMndcZSBl+XM=";
+    };
+    pnpmRoot = "frontend";
+  };
+
+  overrideModAttrs = {
+    preBuild = ''
+      wails build -tags webkit2_41 -o spotiflac
+    '';
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    wails build -tags webkit2_41 -devtools -o spotiflac
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall;
+
+    install -Dm 0755 build/bin/spotiflac $out/bin/spotiflac
+
+    # See https://wails.io/docs/guides/nixos-font
+    wrapProgram $out/bin/spotiflac \
+      --set GIO_EXTRA_MODULES ${glib-networking}/lib/gio/modules \
+      --set XDG_DATA_DIRS ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name} \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
+
+    runHook postInstall;
+  '';
+
+  vendorHash = "sha256-ZUmQPOMkeF8YUow6gr4yyRnPJIbCnAltM50H5yo3MGs=";
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "spotiflac";
+      desktopName = "SpotiFLAC";
+      exec = "spotiflac %u";
+      icon = "SpotiFLAC";
+      terminal = false;
+      categories = [ "AudioVideo" ];
+    })
+  ];
+
+  meta = {
+    description = "Get Spotify tracks in true FLAC from Tidal, Qobuz & Amazon Music — no account required";
+    homepage = "https://github.com/afkarxyz/SpotiFLAC/";
+    changelog = "https://github.com/afkarxyz/SpotiFLAC/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "spotiflac";
+    maintainers = with lib.maintainers; [
+      Superredstone
+    ];
+  };
+})
