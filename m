From: "Oliver Hagenauer" <oliverhagenauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notion-electron: init at 2.2.3
Date: Fri, 26 Jun 2026 12:35:53 +0000
Message-ID: <535626.patch.52f977f030f1@nixpkgs.nixlore.dev>
In-Reply-To: <535626@nixpkgs.nixlore.dev>
References: <535626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535626/commits/52f977f030f1ec27275d3be1a75c6680e5ac4533
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion-electron/package.nix | 61 +++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/no/notion-electron/package.nix

diff --git a/pkgs/by-name/no/notion-electron/package.nix b/pkgs/by-name/no/notion-electron/package.nix
new file mode 100644
index 000000000000..956b92b06f8f
--- /dev/null
+++ b/pkgs/by-name/no/notion-electron/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  makeWrapper,
+  desktop-file-utils,
+  electron,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "notion-electron";
+  version = "2.2.3";
+
+  src = fetchFromGitHub {
+    owner = "anechunaev";
+    repo = "notion-electron";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Or0Dd9ZfKfyi6DbDHOgCK1zz+PUHeONCfb53C1dIqS8=";
+  };
+
+  npmDepsHash = "sha256-39zUDddZVK5XwKJeBfmVDNHPkcLJgRcXJX9c3RYftlA";
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    desktop-file-utils
+  ];
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    mkdir -p $out/share/applications
+
+    cp notion-electron.desktop $out/share/applications/
+
+    cp assets/icons/desktop.png $out/share/icons/hicolor/256x256/apps/notion-electron.png
+
+    desktop-file-edit \
+      --set-key="Exec" --set-value="notion-electron %U" \
+      $out/share/applications/notion-electron.desktop
+
+    # Disable update functionality as it will be handled via nixpkgs
+    makeWrapper ${electron}/bin/electron $out/bin/notion-electron \
+              --add-flags '--disable-update-functionality' \
+              --add-flags $out/lib/node_modules/notion-electron
+  '';
+
+  meta = {
+    description = "Enhanced Notion Desktop client for Linux";
+    homepage = "https://github.com/anechunaev/notion-electron";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Mowerick ];
+    platforms = lib.platforms.linux;
+    mainProgram = "notion-electron";
+  };
+})
