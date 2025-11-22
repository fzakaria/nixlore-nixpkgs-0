From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookup: init at 1.1.5
Date: Sat, 22 Nov 2025 10:16:58 +0000
Message-ID: <463964.patch.3191bbd0efca@nixpkgs.nixlore.dev>
In-Reply-To: <463964@nixpkgs.nixlore.dev>
References: <463964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463964/commits/3191bbd0efca4338542c1cd288445b36169d1931
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookup/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/bo/bookup/package.nix

diff --git a/pkgs/by-name/bo/bookup/package.nix b/pkgs/by-name/bo/bookup/package.nix
new file mode 100644
index 000000000000..b4e70eea3080
--- /dev/null
+++ b/pkgs/by-name/bo/bookup/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libadwaita,
+  gtksourceview5,
+  webkitgtk_6_0,
+  discount,
+  sqlite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bookup";
+  version = "1.1.5";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "ilhooq";
+    repo = "bookup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s2j9AQMDJaKtYyXtHDscujPv2KIvO0pnX/OnXma93Ro=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext # msgfmt
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    libadwaita
+    gtksourceview5
+    webkitgtk_6_0
+    discount
+    sqlite
+  ];
+
+  meta = {
+    description = "Markdown note-taking application for Gnome";
+    homepage = "https://gitlab.gnome.org/ilhooq/bookup";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ zendo ];
+    mainProgram = "bookup";
+  };
+})
