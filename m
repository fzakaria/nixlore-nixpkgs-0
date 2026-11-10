From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jotty: init at 2.5.0
Date: Tue, 10 Nov 2026 08:32:36 +0000
Message-ID: <585998.patch.da0bb13d23ac@nixpkgs.nixlore.dev>
In-Reply-To: <585998@nixpkgs.nixlore.dev>
References: <585998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585998/commits/da0bb13d23ac6373d448072afc23b2e5ad64c1be
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jotty/package.nix | 78 +++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/jo/jotty/package.nix

diff --git a/pkgs/by-name/jo/jotty/package.nix b/pkgs/by-name/jo/jotty/package.nix
new file mode 100644
index 000000000000..74c5824da9d4
--- /dev/null
+++ b/pkgs/by-name/jo/jotty/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  ncurses,
+  wayland,
+  libxkbcommon,
+  libGL,
+  fontconfig,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  runtimeLibs = [
+    wayland
+    libxkbcommon
+    libGL
+    fontconfig
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jotty";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "justanoobcoder";
+    repo = "jotty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VJkM0QdICmumH+v2TMScNA/1S86wOGA4M8Qq54tl4KY=";
+  };
+
+  cargoHash = "sha256-ntocR61v8fW+BX1GD2mt8pO3wxLPtCr+sMynbvebA+g=";
+
+  outputs = [
+    "out"
+    "terminfo"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    ncurses
+  ];
+
+  buildInputs = runtimeLibs;
+
+  propagatedUserEnvPkgs = [ (placeholder "terminfo") ];
+
+  postInstall = ''
+    install -Dm644 extra/jotty.desktop -t $out/share/applications
+    install -Dm644 extra/jotty.svg -t $out/share/icons/hicolor/scalable/apps
+
+    mkdir -p $terminfo/share/terminfo
+    tic -x -o $terminfo/share/terminfo extra/jotty.terminfo
+    ln -s $terminfo/share/terminfo $out/share/terminfo
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeLibs} $out/bin/jotty
+  '';
+
+  __structuredAttrs = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland-native terminal emulator";
+    homepage = "https://github.com/justanoobcoder/jotty";
+    changelog = "https://github.com/justanoobcoder/jotty/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ justanoobcoder ];
+    mainProgram = "jotty";
+    platforms = lib.platforms.linux;
+  };
+})
