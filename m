From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kasasa: init at 1.1.4
Date: Mon, 15 Dec 2025 12:40:14 +0000
Message-ID: <471016.patch.358e55dca109@nixpkgs.nixlore.dev>
In-Reply-To: <471016@nixpkgs.nixlore.dev>
References: <471016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471016/commits/358e55dca10948cd5efac63af23d9cfbbe71a89d
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moduon MT-10454
---
 pkgs/by-name/ka/kasasa/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ka/kasasa/package.nix

diff --git a/pkgs/by-name/ka/kasasa/package.nix b/pkgs/by-name/ka/kasasa/package.nix
new file mode 100644
index 000000000000..05a34d1c454e
--- /dev/null
+++ b/pkgs/by-name/ka/kasasa/package.nix
@@ -0,0 +1,55 @@
+{
+  desktop-file-utils,
+  fetchFromGitHub,
+  gettext,
+  gtk4,
+  lib,
+  libadwaita,
+  libportal-gtk4,
+  meson,
+  ninja,
+  pkg-config,
+  stdenv,
+  wrapGAppsHook4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kasasa";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "KelvinNovais";
+    repo = "Kasasa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y5Ml5kHKk5f1RcRKdvS/9JO0dIWpotU1qtjjmpDJ1f4=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    desktop-file-utils
+    gettext
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    libportal-gtk4
+  ];
+
+  meta = {
+    description = "Snip and pin useful information to a small floating window";
+    longDescription = ''
+      Clip and pin what's important to a small floating window, so you don't
+      have to switch between windows or workspaces repeatedly. The window can
+      become miniaturized or have its opacity reduced, in order to not block
+      what's behind it.
+    '';
+    homepage = "https://github.com/KelvinNovais/Kasasa";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "kasasa";
+    maintainers = with lib.maintainers; [ yajo ];
+    platforms = lib.platforms.linux;
+  };
+})
