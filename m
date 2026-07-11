From: "mmc" <nixpkg.concur071@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spectral-mic: init at 0.8.0
Date: Sat, 11 Jul 2026 19:30:29 +0000
Message-ID: <540834.patch.2597a6b7e5f4@nixpkgs.nixlore.dev>
In-Reply-To: <540834@nixpkgs.nixlore.dev>
References: <540834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540834/commits/2597a6b7e5f4bb4d8397e82221f7131368f20136
X-GitHub-Login: mmclinton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectral-mic/package.nix | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/sp/spectral-mic/package.nix

diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
new file mode 100644
index 000000000000..702ede9af6b9
--- /dev/null
+++ b/pkgs/by-name/sp/spectral-mic/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  makeWrapper,
+  libxkbcommon,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  fontconfig,
+  pipewire,
+  versionCheckHook,
+}:
+let
+  # Loaded via dlopen at runtime by winit (x11-dl, xkbcommon-dl) and
+  # wayland-sys; everything linked at build time (fontconfig, pipewire)
+  # resolves through the binary's RUNPATH instead.
+  dlopenLibs = [
+    libxkbcommon
+    wayland
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "spectral-mic";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "mmc";
+    repo = "spectral";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2HaTOLhHVLYKnEsWjvLf1GqPvtBdrjotG1kZj9mbwkk=";
+  };
+
+  cargoHash = "sha256-OMrYfPQim9H178LnRUg2Ues9Nf2txz4u+tEddrllKME=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    fontconfig
+    pipewire
+  ];
+
+  postInstall = ''
+    install -Dm644 assets/page.codeberg.mmc.Spectral.desktop $out/share/applications/page.codeberg.mmc.Spectral.desktop
+    install -Dm644 assets/page.codeberg.mmc.Spectral.metainfo.xml $out/share/metainfo/page.codeberg.mmc.Spectral.metainfo.xml
+    install -Dm644 assets/spectral.png $out/share/icons/hicolor/512x512/apps/page.codeberg.mmc.Spectral.png
+    install -Dm644 THIRD-PARTY.md $out/share/licenses/spectral-mic/THIRD-PARTY.md
+
+    wrapProgram $out/bin/spectral \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath dlopenLibs}"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Real-time audio noise suppression application";
+    longDescription = ''
+      Spectral is a real-time audio noise suppression application powered by
+      RNNoise, a hybrid DSP and neural-network-based noise suppression system.
+      It creates a virtual microphone that can be used with any application,
+      filtering out background noise in real-time.
+    '';
+    homepage = "https://codeberg.org/mmc/spectral";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.mmclinton ];
+    mainProgram = "spectral";
+    platforms = lib.platforms.linux;
+  };
+})
