From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xenity: init at 3.44.6
Date: Sun, 08 Nov 2026 16:23:45 +0000
Message-ID: <584992.patch.95d7070ad28f@nixpkgs.nixlore.dev>
In-Reply-To: <584992@nixpkgs.nixlore.dev>
References: <584992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584992/commits/95d7070ad28f9b33a4a565e5333a1f31991cb6b1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenity/package.nix | 49 ++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/xe/xenity/package.nix

diff --git a/pkgs/by-name/xe/xenity/package.nix b/pkgs/by-name/xe/xenity/package.nix
new file mode 100644
index 000000000000..a05b19a07c56
--- /dev/null
+++ b/pkgs/by-name/xe/xenity/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gettext,
+  gtk3,
+  libx11,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xenity";
+  version = "3.44.6";
+
+  src = fetchFromGitHub {
+    owner = "xapp-project";
+    repo = "xenity";
+    tag = finalAttrs.version;
+    hash = "sha256-X1blrZghuvwjitYxORVHogZ4qRAc3pLonDBt0xY6NUg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libx11
+  ];
+
+  meta = {
+    description = "Drop-in replacement for Zenity 3.44 (GTK3)";
+    homepage = "https://github.com/xapp-project/xenity";
+    license = lib.licenses.lgpl21Plus;
+    mainProgram = "xenity";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.cinnamon ];
+  };
+})
