From: "John Rizzo" <johnrizzo1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] photocraft: init at 0.5.0
Date: Sun, 11 Oct 2026 20:22:38 +0000
Message-ID: <572947.patch.3bd37544dc14@nixpkgs.nixlore.dev>
In-Reply-To: <572947@nixpkgs.nixlore.dev>
References: <572947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572947/commits/3bd37544dc14e87d5df882d13aaee1d2f5b66791
X-GitHub-Login: johnrizzo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocraft/package.nix | 179 +++++++++++++++++++++++++
 1 file changed, 179 insertions(+)
 create mode 100644 pkgs/by-name/ph/photocraft/package.nix

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
new file mode 100644
index 000000000000..030fedfaaef6
--- /dev/null
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -0,0 +1,179 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  makeWrapper,
+  fontconfig,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  libxcb,
+  libxkbcommon,
+  wayland,
+  wayland-scanner ? null,
+  vulkan-loader,
+  autoAddDriverRunpath ? null,
+  apple-sdk ? null,
+  withCraftFonts ? true,
+  withHeif ? true,
+  defaultToXWayland ? false,
+  xwayland ? null,
+}:
+
+let
+  pname = "photocraft";
+  version = "0.5.0";
+  commit = "e5e3e397523b4db6a016dd19526e4c68514fcc72";
+  buildDate = "2026-10-08";
+
+  craftFonts = fetchFromGitHub {
+    owner = "storytold";
+    repo = "craft-fonts";
+    rev = "abb83316d96aa59c1cf64784289e378fe9fa5695";
+    hash = "sha256-e+6HpOYoAFTh6mNfGBBw2njnBzcE8W8+Jybv1+dKOCA=";
+  };
+
+  runtimeLibs = lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    vulkan-loader
+    libxkbcommon
+    wayland
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+    libxcb
+    fontconfig
+  ];
+
+  workspacePackages = [
+    "-p"
+    "photocraft"
+    "-p"
+    "photocraft-cli"
+  ];
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "photocraft";
+    rev = "v${version}";
+    hash = "sha256-Ye8Fv4CPBUtqi1ZAJvXfpvyaXk7Ga9BAwl2nrsLEZWA=";
+  };
+
+  cargoHash = "sha256-Id7pMLTkMvW/3/CESTGnWpdVVoF7yJLnbNMTQVt8n3s=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux (
+    lib.optional (wayland-scanner != null) wayland-scanner
+    ++ lib.optional (autoAddDriverRunpath != null) autoAddDriverRunpath
+  );
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux runtimeLibs
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk
+    ];
+
+  cargoBuildFlags = workspacePackages;
+  cargoTestFlags = workspacePackages;
+
+  buildFeatures = lib.optionals withHeif [ "heif" ];
+
+  env =
+    lib.optionalAttrs withCraftFonts {
+      CRAFT_FONTS_DIR = "${craftFonts}";
+      CRAFT_FONTS_REQUIRED = "1";
+    }
+    // {
+      PHOTOCRAFT_BUILD_SHA = commit;
+      PHOTOCRAFT_BUILD_DATE = buildDate;
+    };
+
+  postInstall = ''
+    install -Dm644 packaging/linux/ai.storyteller.photocraft.desktop $out/share/applications/ai.storyteller.photocraft.desktop
+    install -Dm644 packaging/linux/ai.storyteller.photocraft.mime.xml $out/share/mime/packages/ai.storyteller.photocraft.xml
+
+    mkdir -p $out/share/metainfo
+    substitute packaging/linux/ai.storyteller.photocraft.metainfo.xml.in $out/share/metainfo/ai.storyteller.photocraft.metainfo.xml \
+      --subst-var-by VERSION "${version}" \
+      --subst-var-by DATE "${buildDate}"
+
+    mkdir -p $out/share/icons
+    cp -r assets/app-icon/hicolor $out/share/icons/
+
+    mkdir -p $out/share/doc/photocraft
+    for f in README.md LICENSE-MIT LICENSE-APACHE NOTICE ATTRIBUTION.md; do
+      if [ -f "$f" ]; then
+        install -Dm644 "$f" "$out/share/doc/photocraft/$f"
+      fi
+    done
+  ''
+  + lib.optionalString withCraftFonts ''
+    for lic in ${craftFonts}/fonts/*/OFL.txt; do
+      if [ -f "$lic" ]; then
+        fam=$(basename $(dirname "$lic"))
+        install -Dm644 "$lic" "$out/share/doc/photocraft/OFL-$fam.txt"
+      fi
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+        wrapProgram $out/bin/photocraft \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
+          ${
+            lib.optionalString (xwayland != null) "--prefix PATH : \"${lib.makeBinPath [ xwayland ]}\""
+          } \
+          ${lib.optionalString defaultToXWayland "--unset WAYLAND_DISPLAY --unset WAYLAND_SOCKET"}
+
+        wrapProgram $out/bin/photocraft-cli \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
+
+        makeWrapper $out/bin/.photocraft-wrapped $out/bin/photocraft-xwayland \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
+          ${
+            lib.optionalString (xwayland != null) "--prefix PATH : \"${lib.makeBinPath [ xwayland ]}\""
+          } \
+          --unset WAYLAND_DISPLAY \
+          --unset WAYLAND_SOCKET
+
+        makeWrapper $out/bin/.photocraft-wrapped $out/bin/photocraft-wayland \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
+          ${lib.optionalString (xwayland != null) "--prefix PATH : \"${lib.makeBinPath [ xwayland ]}\""}
+
+        cat >> $out/share/applications/ai.storyteller.photocraft.desktop <<EOF
+
+    Actions=XWayland;Wayland;
+
+    [Desktop Action XWayland]
+    Name=Open under XWayland (Drag and Drop support)
+    Exec=photocraft-xwayland %F
+
+    [Desktop Action Wayland]
+    Name=Open under native Wayland
+    Exec=photocraft-wayland %F
+    EOF
+  '';
+
+  meta = with lib; {
+    description = "Open-source, native image editor and CLI";
+    homepage = "https://github.com/storytold/photocraft";
+    license = with licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ johnrizzo1 ];
+    mainProgram = "photocraft";
+    platforms = platforms.unix;
+  };
+}
