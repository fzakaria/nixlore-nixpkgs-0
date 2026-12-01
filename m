From: "Sergio Idarraga Aguirre" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] penguin-mail: init at 1.0.12
Date: Tue, 01 Dec 2026 21:41:28 +0000
Message-ID: <596292.patch.c30409ff40f6@nixpkgs.nixlore.dev>
In-Reply-To: <596292@nixpkgs.nixlore.dev>
References: <596292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596292/commits/c30409ff40f635f9b4d19f605915881b235ff539
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/penguin-mail/package.nix | 59 ++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/pe/penguin-mail/package.nix

diff --git a/pkgs/by-name/pe/penguin-mail/package.nix b/pkgs/by-name/pe/penguin-mail/package.nix
new file mode 100644
index 000000000000..5fde0381fc92
--- /dev/null
+++ b/pkgs/by-name/pe/penguin-mail/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  glib,
+  gtk4,
+  libadwaita,
+  webkitgtk_6_0,
+  openssl,
+  sqlite,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "penguin-mail";
+  version = "1.0.12";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "c9dev";
+    repo = "penguin-mail";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F6bBphfyMHTH79cscaRkeV/j4oRTyhiRPltUgKqTAhU=";
+  };
+
+  cargoHash = "sha256-+8Dvr/eHTYDJst9/MQ1MS0GLWqmkiVGuRe+cLh2MZOs=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+    glib
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    webkitgtk_6_0
+    openssl
+    sqlite
+  ];
+
+  # Tests spin up a WebKit webview, which needs a display server.
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Mail and calendar for Linux and macOS, written in Rust";
+    homepage = "https://github.com/c9dev/penguin-mail";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sergioia-dev ];
+    mainProgram = "penguin-mail";
+    platforms = lib.platforms.linux;
+  };
+})
