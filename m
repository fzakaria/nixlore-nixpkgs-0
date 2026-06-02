From: "naurissteins" <me@naurissteins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kwybars: init at 0.2.0
Date: Tue, 02 Jun 2026 18:18:49 +0000
Message-ID: <527243.patch.eec35ba83aaa@nixpkgs.nixlore.dev>
In-Reply-To: <527243@nixpkgs.nixlore.dev>
References: <527243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527243/commits/eec35ba83aaaf30ecbef7dfeff657402500761c5
X-GitHub-Login: naurissteins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kw/kwybars/package.nix | 82 +++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/kw/kwybars/package.nix

diff --git a/pkgs/by-name/kw/kwybars/package.nix b/pkgs/by-name/kw/kwybars/package.nix
new file mode 100644
index 000000000000..6fa19fb21b02
--- /dev/null
+++ b/pkgs/by-name/kw/kwybars/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  pkg-config,
+  cava,
+  gdk-pixbuf,
+  gtk4,
+  gtk4-layer-shell,
+  libnotify,
+  pipewire,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kwybars";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "naurissteins";
+    repo = "Kwybars";
+    tag = finalAttrs.version;
+    hash = "sha256-2op54DbnLtp7L2yjLvzdaVG7eFlaW6JT5dCUXEgwWoU=";
+  };
+
+  cargoHash = "sha256-11+YsAHXaNOcJ6NB/5u39UHqwJsMJKGmO7DlBpZIh5E=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    gtk4
+    gtk4-layer-shell
+    libnotify
+    pipewire
+  ];
+
+  cargoBuildFlags = [ "--workspace" ];
+  cargoCheckFlags = [ "--workspace" ];
+
+  postInstall = ''
+    install -Dm644 assets/examples/*.toml -t "$out/share/kwybars/examples"
+    install -Dm644 assets/themes/*.toml -t "$out/share/kwybars/themes"
+    install -Dm644 docs/man/*.1 -t "$out/share/man/man1"
+
+    wrapProgram "$out/bin/kwybars-daemon" \
+      --set KWYBARS_THEMES_DIR "$out/share/kwybars/themes" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          cava
+          libnotify
+        ]
+      }:$out/bin
+
+    wrapProgram "$out/bin/kwybars-overlay" \
+      --set KWYBARS_THEMES_DIR "$out/share/kwybars/themes" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          cava
+          libnotify
+        ]
+      }:$out/bin
+
+    wrapProgram "$out/bin/kwybarsctl" \
+      --set KWYBARS_THEMES_DIR "$out/share/kwybars/themes"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GTK4 real-time audio visualizer overlay for Wayland";
+    homepage = "https://github.com/naurissteins/Kwybars";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ naurissteins ];
+    platforms = lib.platforms.linux;
+  };
+})
