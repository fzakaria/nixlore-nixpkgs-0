From: "John Rizzo" <johnrizzo1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] designcraft: init at 0.6.0
Date: Sun, 11 Oct 2026 20:22:32 +0000
Message-ID: <572947.patch.0c6b5163806d@nixpkgs.nixlore.dev>
In-Reply-To: <572947@nixpkgs.nixlore.dev>
References: <572947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572947/commits/0c6b5163806def662370f3fd39ad53413174809b
X-GitHub-Login: johnrizzo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/designcraft/package.nix | 175 ++++++++++++++++++++++++
 1 file changed, 175 insertions(+)
 create mode 100644 pkgs/by-name/de/designcraft/package.nix

diff --git a/pkgs/by-name/de/designcraft/package.nix b/pkgs/by-name/de/designcraft/package.nix
new file mode 100644
index 000000000000..79cf99869e02
--- /dev/null
+++ b/pkgs/by-name/de/designcraft/package.nix
@@ -0,0 +1,175 @@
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
+  defaultToXWayland ? false,
+  xwayland ? null,
+}:
+
+let
+  pname = "designcraft";
+  version = "0.6.0";
+  commit = "a9124a0517594ce9872f73637e7b841a4967bcf9";
+  buildDate = "2026-10-10";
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
+    "designcraft"
+    "-p"
+    "designcraft-cli"
+  ];
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "designcraft";
+    rev = "v${version}";
+    hash = "sha256-DcLwrFQKOk+Ip2waFfUZ97VwnkBssmU7CrxRTYz+Xuk=";
+  };
+
+  cargoHash = "sha256-mHsJXvsj+osNJOe1sTV9fJwEDj9t7Cm8eYC8JbLw90M=";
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
+  env =
+    lib.optionalAttrs withCraftFonts {
+      CRAFT_FONTS_DIR = "${craftFonts}";
+      CRAFT_FONTS_REQUIRED = "1";
+    }
+    // {
+      DESIGNCRAFT_BUILD_SHA = commit;
+      DESIGNCRAFT_BUILD_DATE = buildDate;
+    };
+
+  postInstall = ''
+    install -Dm644 packaging/linux/ai.storyteller.designcraft.desktop $out/share/applications/ai.storyteller.designcraft.desktop
+    install -Dm644 packaging/linux/ai.storyteller.designcraft.mime.xml $out/share/mime/packages/ai.storyteller.designcraft.xml
+
+    mkdir -p $out/share/metainfo
+    sed -e "s/@VERSION@/${version}/g" -e "s/@DATE@/${buildDate}/g" \
+      packaging/linux/ai.storyteller.designcraft.metainfo.xml.in > $out/share/metainfo/ai.storyteller.designcraft.metainfo.xml
+
+    mkdir -p $out/share/icons
+    cp -r assets/app-icon/hicolor $out/share/icons/
+
+    mkdir -p $out/share/doc/designcraft
+    for f in README.md LICENSE LICENSE-MIT LICENSE-APACHE COPYRIGHT NOTICE ATTRIBUTION.md; do
+      if [ -f "$f" ]; then
+        install -Dm644 "$f" "$out/share/doc/designcraft/$f"
+      fi
+    done
+  ''
+  + lib.optionalString withCraftFonts ''
+    for lic in ${craftFonts}/fonts/*/OFL.txt; do
+      if [ -f "$lic" ]; then
+        fam=$(basename $(dirname "$lic"))
+        install -Dm644 "$lic" "$out/share/doc/designcraft/OFL-$fam.txt"
+      fi
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+        wrapProgram $out/bin/designcraft \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
+          ${
+            lib.optionalString (xwayland != null) "--prefix PATH : \"${lib.makeBinPath [ xwayland ]}\""
+          } \
+          ${lib.optionalString defaultToXWayland "--unset WAYLAND_DISPLAY --unset WAYLAND_SOCKET"}
+
+        wrapProgram $out/bin/designcraft-cli \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
+
+        makeWrapper $out/bin/.designcraft-wrapped $out/bin/designcraft-xwayland \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
+          ${
+            lib.optionalString (xwayland != null) "--prefix PATH : \"${lib.makeBinPath [ xwayland ]}\""
+          } \
+          --unset WAYLAND_DISPLAY \
+          --unset WAYLAND_SOCKET
+
+        makeWrapper $out/bin/.designcraft-wrapped $out/bin/designcraft-wayland \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
+          ${lib.optionalString (xwayland != null) "--prefix PATH : \"${lib.makeBinPath [ xwayland ]}\""}
+
+        cat >> $out/share/applications/ai.storyteller.designcraft.desktop <<EOF
+
+    Actions=XWayland;Wayland;
+
+    [Desktop Action XWayland]
+    Name=Open under XWayland (Drag and Drop support)
+    Exec=designcraft-xwayland %F
+
+    [Desktop Action Wayland]
+    Name=Open under native Wayland
+    Exec=designcraft-wayland %F
+    EOF
+  '';
+
+  meta = with lib; {
+    description = "Clean-room desktop publishing and page layout in pure Rust";
+    homepage = "https://github.com/storytold/designcraft";
+    license = with licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ johnrizzo1 ];
+    mainProgram = "designcraft";
+    platforms = platforms.unix;
+  };
+}
