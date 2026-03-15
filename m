From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] app-icon-preview: init at 3.5.1
Date: Sun, 15 Mar 2026 14:07:36 +0000
Message-ID: <500082.patch.16e01c2268fc@nixpkgs.nixlore.dev>
In-Reply-To: <500082@nixpkgs.nixlore.dev>
References: <500082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500082/commits/16e01c2268fc164293786b5f6e7414eaab68b89f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/app-icon-preview/package.nix | 62 ++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ap/app-icon-preview/package.nix

diff --git a/pkgs/by-name/ap/app-icon-preview/package.nix b/pkgs/by-name/ap/app-icon-preview/package.nix
new file mode 100644
index 000000000000..61a93b60fd89
--- /dev/null
+++ b/pkgs/by-name/ap/app-icon-preview/package.nix
@@ -0,0 +1,62 @@
+{
+  cargo,
+  desktop-file-utils,
+  fetchFromGitLab,
+  lib,
+  libadwaita,
+  libxml2,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  rustc,
+  rustPlatform,
+  stdenv,
+  wrapGAppsHook4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "app-icon-preview";
+  version = "3.5.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "design";
+    repo = "app-icon-preview";
+    tag = finalAttrs.version;
+    hash = "sha256-sfQFmQ27JUu92ArCi1dTnD3sWoUl/0tJguMvR1BoK/Q=";
+    forceFetchGit = true;
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-WGzXjIgZBwuBbSWK+EWDMW2kfqeoYHMsP4TXglR2Sc4=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    libxml2
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for designing applications icons";
+    homepage = "https://gitlab.gnome.org/World/design/app-icon-preview";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "app-icon-preview";
+    maintainers = with lib.maintainers; [ hythera ];
+    platforms = lib.platforms.linux;
+  };
+})
