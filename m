From: "joncorv" <joncorv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nmrs-gui: init at 1.5.1
Date: Tue, 02 Dec 2025 23:42:32 +0000
Message-ID: <467311.patch.b4f6adc2a0dd@nixpkgs.nixlore.dev>
In-Reply-To: <467311@nixpkgs.nixlore.dev>
References: <467311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467311/commits/b4f6adc2a0ddefb157ba8a11717e2a3042107c2e
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmrs-gui/package.nix | 73 ++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/nm/nmrs-gui/package.nix

diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
new file mode 100644
index 000000000000..b7e78e7064b6
--- /dev/null
+++ b/pkgs/by-name/nm/nmrs-gui/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  glib-networking,
+  pkg-config,
+  wrapGAppsHook4,
+  nix-update-script,
+  libxkbcommon,
+  wayland,
+  glib,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nmrs-gui";
+  version = "1.5.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "networkmanager-rs";
+    repo = "nmrs-gui";
+    rev = "182150da4f4e05a2b4d5c9dd03d8b0c78ec5c048";
+    hash = "sha256-Q9ZZeAGMMgUfiMd+a7wF+lKKdU9K1w0oplvJos3UGGE=";
+  };
+
+  cargoHash = "sha256-+3s8UXESAh8FuOtSMvcVQ3DExPapYe0n4VKYyFnTlj4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib-networking
+    libxkbcommon
+    wayland
+    glib
+    gobject-introspection
+    gtk4
+    libadwaita
+  ];
+
+  preCheck = ''
+    export XDG_RUNTIME_DIR="$TMPDIR"
+    export XDG_DATA_HOME="$TMPDIR"
+  '';
+
+  checkFlags = [
+    # these 2 tests try to initialize GTK, which isn't avail in sandbox.
+    "--skip=app_initializes_without_panic"
+    "--skip=style_css_loads"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  postInstall = ''
+    install -D nmrs.desktop -t $out/share/applications
+  '';
+
+  meta = {
+    description = "Wayland-native frontend for NetworkManager";
+    homepage = "https://github.com/networkmanager-rs/nmrs-gui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      cachebag
+      joncorv
+    ];
+    mainProgram = "nmrs-gui";
+    platforms = lib.platforms.linux;
+  };
+})
