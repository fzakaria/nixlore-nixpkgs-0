From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapfast: init at 0.19.0
Date: Sat, 03 Oct 2026 19:49:14 +0000
Message-ID: <569943.patch.fd78c24b8b73@nixpkgs.nixlore.dev>
In-Reply-To: <569943@nixpkgs.nixlore.dev>
References: <569943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569943/commits/fd78c24b8b73d43ccfbdb811d9b15858e717b53c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45d5edeefbb278a353fe21d4c33230959ac57f50)
---
 pkgs/by-name/za/zapfast/package.nix | 118 ++++++++++++++++++++++++++++
 1 file changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/za/zapfast/package.nix

diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
new file mode 100644
index 000000000000..48aacdff553b
--- /dev/null
+++ b/pkgs/by-name/za/zapfast/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  perl,
+  makeWrapper,
+  icnsify,
+  nix-update-script,
+  rcodesign,
+  alsa-lib,
+  libGL,
+  libx11,
+  libxkbcommon,
+  wayland,
+  libxcursor,
+  libxi,
+  libxrandr,
+  liberation_ttf,
+  apple-sdk_15,
+}:
+
+let
+  runtimeLibraries = [
+    libxkbcommon
+    wayland
+    libGL
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+  ];
+in
+rustPlatform.buildRustPackage rec {
+  pname = "zapfast";
+  version = "0.19.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crmne";
+    repo = "zapfast";
+    tag = "v${version}";
+    hash = "sha256-FDB9iAkDL2uaHKpSam1ehc8yGbrYbZy2A5NqE2oXs8Q=";
+  };
+
+  cargoHash = "sha256-VOpJLNyR8yl2NbEg17rCw/Uzci9d65pdwChlyj7o0H0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    perl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    rcodesign
+    icnsify
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      libGL
+      libx11
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
+  env.ZAPFAST_TEST_RTL_FONT = "${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf";
+
+  cargoTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--lib"
+    "--bin"
+    "zapfast"
+    # skips "--test" "macos_menu", AppKit menus test fails in build sandbox
+  ];
+
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/zapfast \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibraries}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      rcodesign sign "$out/Applications/ZapFast.app"
+    '';
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 packaging/applications/zapfast.desktop \
+        $out/share/applications/zapfast.desktop
+
+      install -Dm644 packaging/icons/zapfast.svg \
+        $out/share/icons/hicolor/scalable/apps/zapfast.svg
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      app="$out/Applications/ZapFast.app/Contents"
+      mkdir -p "$app/MacOS" "$app/Resources"
+      cp "$out/bin/zapfast" "$app/MacOS/zapfast"
+      icnsify packaging/macos/icon-1024.png -o "$app/Resources/zapfast.icns"
+      substitute packaging/macos/Info.plist "$app/Info.plist" \
+        --replace-fail __VERSION__ "${version}"
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Fast native WhatsApp client";
+    homepage = "https://zapfast.rocks";
+    changelog = "https://github.com/crmne/zapfast/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "zapfast";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
