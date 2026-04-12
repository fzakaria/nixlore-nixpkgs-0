From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcg: init at 4.0.2
Date: Sun, 12 Apr 2026 22:20:04 +0000
Message-ID: <509402.patch.fd78761361e0@nixpkgs.nixlore.dev>
In-Reply-To: <509402@nixpkgs.nixlore.dev>
References: <509402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509402/commits/fd78761361e088d0f5abd4e8d1d4746d6d7a207c
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcg/package.nix | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcg/package.nix

diff --git a/pkgs/by-name/mc/mcg/package.nix b/pkgs/by-name/mc/mcg/package.nix
new file mode 100644
index 000000000000..be61e627bc1a
--- /dev/null
+++ b/pkgs/by-name/mc/mcg/package.nix
@@ -0,0 +1,66 @@
+{
+  desktop-file-utils,
+  fetchFromCodeberg,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  lib,
+  meson,
+  ninja,
+  python3Packages,
+  wrapGAppsHook4,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "CoverGrid";
+  version = "4.0.2";
+
+  format = "other";
+
+  src = fetchFromCodeberg {
+    owner = "suruatoel";
+    repo = "mcg";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-zQAsfUcf7MYxaujIVlHsc2D/1t9aDh0gH3c+3CwL7Wg=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils # for update-desktop-database
+    gobject-introspection
+    gtk4
+    wrapGAppsHook4
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    python-dateutil
+    keyring
+    avahi
+  ];
+
+  # Avoid double wrapped binaries. See "When using wrapGApps* hook with special
+  # derivers or hooks you can end up with double wrapped binaries" in the Nixpkgs reference manual.
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "Client for the Music Player Daemon (MPD), focusing on albums instead of single tracks";
+    longDescription = ''
+      Client for the Music Player Daemon (MPD), focusing on albums instead of single tracks.
+      Also known as CoverGrid.
+    '';
+    homepage = "https://www.suruatoel.xyz/codes/mcg";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jfly ];
+    platforms = lib.platforms.all;
+    mainProgram = "mcg";
+  };
+})
