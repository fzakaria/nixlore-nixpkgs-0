From: "joncorv" <joncorv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nmrs: init at 0.1.1
Date: Tue, 02 Dec 2025 19:30:57 +0000
Message-ID: <467240.patch.e85f53d24624@nixpkgs.nixlore.dev>
In-Reply-To: <467240@nixpkgs.nixlore.dev>
References: <467240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467240/commits/e85f53d2462443f274e8910f20f0e901dd191aaa
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmrs/package.nix | 59 ++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/nm/nmrs/package.nix

diff --git a/pkgs/by-name/nm/nmrs/package.nix b/pkgs/by-name/nm/nmrs/package.nix
new file mode 100644
index 000000000000..f27f5701c19a
--- /dev/null
+++ b/pkgs/by-name/nm/nmrs/package.nix
@@ -0,0 +1,59 @@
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
+  pname = "nmrs";
+  version = "0.1.1-beta";
+
+  src = fetchFromGitHub {
+    owner = "cachebag";
+    repo = "nmrs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ir5GaPVWEbL0/ABVcX2OFibBoNf6Yfj+R6VqtxZ8Igo=";
+  };
+
+  cargoHash = "sha256-bGfDO3kLwecOnXMr+L1o4nUytx8hQGqdNOmOZHnG3/Y=";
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
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland-native frontend for NetworkManager";
+    homepage = "https://github.com/cachebag/nmrs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      cachebag
+      joncorv
+    ];
+    mainProgram = "nmrs-ui";
+    platforms = lib.platforms.linux;
+  };
+})
