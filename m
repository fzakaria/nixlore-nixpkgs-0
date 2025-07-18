From: "thtrf" <r3769.tv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orbvis: init at 0.3.2
Date: Fri, 18 Jul 2025 14:17:45 +0000
Message-ID: <426398.patch.cc31439edcb8@nixpkgs.nixlore.dev>
In-Reply-To: <426398@nixpkgs.nixlore.dev>
References: <426398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426398/commits/cc31439edcb873e1b4fbd7727df880190830a59a
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbvis/package.nix | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/or/orbvis/package.nix

diff --git a/pkgs/by-name/or/orbvis/package.nix b/pkgs/by-name/or/orbvis/package.nix
new file mode 100644
index 000000000000..4b356e652eaa
--- /dev/null
+++ b/pkgs/by-name/or/orbvis/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gtk3,
+  curl,
+  libepoxy,
+  meson,
+  ninja,
+  wrapGAppsHook3,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "orbvis";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "wojciech-graj";
+    repo = "orbvis";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kPbRhm+HymY6DuR4JgE6qTTYKGIqVxvwxtveu7dOOO0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    curl
+    libepoxy
+  ];
+
+  postInstall = ''
+    install -Dm444 $src/flatpak/io.github.wojciech_graj.OrbVis.desktop -t $out/share/applications
+    install -Dm444 $src/flatpak/128x128/io.github.wojciech_graj.OrbVis.png -t $out/share/icons/hicolor/128x128/apps
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "View and propagate the full CelesTrak satellite catalog in realtime";
+    homepage = "https://github.com/wojciech-graj/OrbVis";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ thtrf ];
+    mainProgram = "orbvis";
+    platforms = lib.platforms.linux;
+  };
+})
