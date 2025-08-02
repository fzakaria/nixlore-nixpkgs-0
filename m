From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nucleus: init at 1
Date: Sat, 02 Aug 2025 18:20:17 +0000
Message-ID: <430432.patch.eaa197d9eb71@nixpkgs.nixlore.dev>
In-Reply-To: <430432@nixpkgs.nixlore.dev>
References: <430432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430432/commits/eaa197d9eb71229287e4628f497fb9e0ee783bbc
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nucleus/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/nu/nucleus/package.nix

diff --git a/pkgs/by-name/nu/nucleus/package.nix b/pkgs/by-name/nu/nucleus/package.nix
new file mode 100644
index 000000000000..96fd47a7c1fe
--- /dev/null
+++ b/pkgs/by-name/nu/nucleus/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitea,
+  ninja,
+  meson,
+  pkg-config,
+  wrapGAppsHook4,
+  glib,
+  desktop-file-utils,
+  appstream-glib,
+  blueprint-compiler,
+  libadwaita,
+  nix-update-script,
+}:
+let
+  version = "1";
+in
+python3Packages.buildPythonApplication {
+  pname = "nucleus";
+  inherit version;
+  pyproject = false;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "lo-vely";
+    repo = "nucleus";
+    tag = "v${version}";
+    hash = "sha256-8y3sbtfq4hZuEwReduIkud91SOj9XrURrZRUs2M74mQ=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    glib
+    desktop-file-utils
+    appstream-glib
+    blueprint-compiler
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  dontWrapGApps = true;
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unofficial GNOME Periodic Table";
+    homepage = "https://codeberg.org/lo-vely/nucleus";
+    changelog = "https://codeberg.org/lo-vely/nucleus/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "nucleus";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.awwpotato ];
+  };
+}
