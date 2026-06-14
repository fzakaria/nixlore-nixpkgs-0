From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wewa: init at 0.3.5
Date: Sun, 14 Jun 2026 15:47:53 +0000
Message-ID: <531701.patch.866b3a3f28d8@nixpkgs.nixlore.dev>
In-Reply-To: <531701@nixpkgs.nixlore.dev>
References: <531701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531701/commits/866b3a3f28d8b4686299013c5a27665745c80a39
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wewa/package.nix | 61 ++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/we/wewa/package.nix

diff --git a/pkgs/by-name/we/wewa/package.nix b/pkgs/by-name/we/wewa/package.nix
new file mode 100644
index 000000000000..f5ad9f9a2c81
--- /dev/null
+++ b/pkgs/by-name/we/wewa/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  rustPlatform,
+  atk,
+  gtk-layer-shell,
+  gtk3,
+  glib,
+  glib-networking,
+  nix-update-script,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wewa";
+  version = "0.3.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ownself";
+    repo = "wewa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cVd3v02sT/RnpM2u5thS2esb/GLJ2++07tTK7UjPXnU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    atk
+    gtk3
+    glib
+    glib-networking
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gtk-layer-shell
+    webkitgtk_4_1
+  ];
+
+  cargoHash = "sha256-Jvl9+LiFvMI1k7jCJh2WPz7FaPo0KSxSVLaCXbFAXKs=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform cli dynamic wallpaper tool to make website or shader as your wallpaper";
+    homepage = "https://github.com/ownself/wewa";
+    changelog = "https://github.com/ownself/wewa/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ choco98 ];
+    mainProgram = "wewa";
+  };
+})
