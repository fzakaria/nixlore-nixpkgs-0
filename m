From: "Rexiel Scarlet" <37258415+Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] winboat: init at 0.8.7
Date: Sat, 11 Oct 2025 17:30:13 +0000
Message-ID: <451068.patch.4fdc48ee7d9f@nixpkgs.nixlore.dev>
In-Reply-To: <451068@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068/commits/4fdc48ee7d9f4d8259579d0b6aff74c3312cc5bb
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/winboat/guest-server.nix |  37 +++++++
 pkgs/by-name/wi/winboat/package.nix      | 123 +++++++++++++++++++++++
 2 files changed, 160 insertions(+)
 create mode 100644 pkgs/by-name/wi/winboat/guest-server.nix
 create mode 100644 pkgs/by-name/wi/winboat/package.nix

diff --git a/pkgs/by-name/wi/winboat/guest-server.nix b/pkgs/by-name/wi/winboat/guest-server.nix
new file mode 100644
index 000000000000..15ae46e6ae44
--- /dev/null
+++ b/pkgs/by-name/wi/winboat/guest-server.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  winboat,
+}:
+buildGoModule {
+  inherit (winboat) version src;
+  modRoot = "guest_server";
+  pname = "winboat-guest-server";
+  vendorHash = "sha256-JglpTv1hkqxmcbD8xmG80Sukul5hzGyyANfe+GeKzQ4=";
+
+  env = {
+    GOOS = "windows";
+    GOARCH = "amd64";
+    PACKAGE = "winboat-server";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${winboat.version}"
+    "-X main.CommitHash=${winboat.src.rev}"
+  ];
+
+  meta = {
+    mainProgram = "winboat-server.exe";
+    description = "Guest server for winboat";
+    homepage = "https://github.com/TibixDev/winboat";
+    changelog = "https://github.com/TibixDev/winboat/releases/tag/v${winboat.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      rexies
+      ppom
+    ];
+    platforms = [ "x86_64-windows" ];
+  };
+}
diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
new file mode 100644
index 000000000000..68c725210acc
--- /dev/null
+++ b/pkgs/by-name/wi/winboat/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  electron,
+  zip,
+  nodejs_24,
+  makeWrapper,
+  udev,
+  usbutils,
+  freerdp,
+  docker-compose,
+  pkgsCross,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+}:
+buildNpmPackage (final: {
+  pname = "winboat";
+  version = "0.8.7";
+
+  src = fetchFromGitHub {
+    owner = "TibixDev";
+    repo = "winboat";
+    tag = "v${final.version}";
+    hash = "sha256-30WzvdY8Zn4CAj76bbC0bevuTeOSfDo40FPWof/39Es=";
+  };
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "main/main.js" "src/main/main.ts"
+  '';
+
+  nativeBuildInputs = [
+    zip
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [ udev ];
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  npmDepsHash = "sha256-nW+cGX4Y0Ndn1ubo4U3n8ZrjM5NkxIt4epB0AghPrNQ=";
+  nodejs = nodejs_24;
+  makeCacheWritable = true;
+
+  guest-server = pkgsCross.mingwW64.callPackage ./guest-server.nix { };
+  passthru = {
+    guest-server = final.guest-server;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "guest-server"
+      ];
+    };
+  };
+
+  buildPhase = ''
+    node scripts/build.ts
+    npm exec electron-builder --linux -- \
+      --dir \
+      -c.electronDist=${electron.dist} \
+      -c.electronVersion=${electron.version} \
+      -c.npmRebuild=false
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # install built artifacts
+    mkdir -p $out/bin $out/share/winboat
+    cp -r dist/linux-unpacked/resources $out/share/winboat/resources
+
+    # install winboat icon
+    install -Dm444 icons/icon.png $out/share/icons/hicolor/256x256/apps/winboat.png
+
+    # copy the the winboat-guest-server executable and generate the zip
+    cp ${lib.getExe final.guest-server} $out/share/winboat/resources/guest_server/winboat_guest_server.exe
+    (cd $out/share/winboat/resources/guest_server/ && zip -r winboat_guest_server.zip .)
+
+    # symlink data/ and guest_server/ into parent folder
+    ln -sf $out/share/winboat/resources/data $out/share/winboat/data
+    ln -sf $out/share/winboat/resources/guest_server $out/share/winboat/guest_server
+
+    makeWrapper ${electron}/bin/electron $out/bin/winboat \
+      --add-flag "$out/share/winboat/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          usbutils
+          docker-compose
+          freerdp
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "winboat";
+      desktopName = "WinBoat";
+      type = "Application";
+      exec = "winboat %U";
+      terminal = false;
+      icon = "winboat";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  meta = {
+    mainProgram = "winboat";
+    description = "Run Windows apps on Linux with seamless integration";
+    homepage = "https://github.com/TibixDev/winboat";
+    changelog = "https://github.com/TibixDev/winboat/releases/tag/v${final.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      rexies
+      ppom
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
