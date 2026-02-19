From: "Anninzy" <143312793+Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] org-freedesktop-filemanager1-common: init at 0-unstable-2025-10-12
Date: Thu, 19 Feb 2026 16:24:01 +0000
Message-ID: <492161.patch.e7463d808a3a@nixpkgs.nixlore.dev>
In-Reply-To: <492161@nixpkgs.nixlore.dev>
References: <492161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492161/commits/e7463d808a3a07f58048cde044c85df463c2d9d5
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix

diff --git a/pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix b/pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix
new file mode 100644
index 000000000000..fa7f9e80269d
--- /dev/null
+++ b/pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  dbus,
+  systemdLibs,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "org-freedesktop-filemanager1-common";
+  version = "0-unstable-2025-10-12";
+
+  src = fetchFromGitHub {
+    owner = "boydaihungst";
+    repo = "org.freedesktop.FileManager1.common";
+    rev = "7f516129ac71be409dc415421859de68c1a2ed0e";
+    hash = "sha256-FCmNqz8JaP6XUaJOoWw5Lfls3ThdY+Yv2kRdk8XIRic=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    systemdLibs
+  ];
+
+  postInstall = ''
+    for file in $out/share/org.freedesktop.FileManager1.common/*-wrapper.sh; do
+      name=''${file##*/}
+      name=''${name%-wrapper.sh}
+      sed -i "s|^cmd=.*|cmd=\"$name\"|" "$file"
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Using File Manager DBus Interface to open file manager and hover over file(s)/folder(s)";
+    homepage = "https://github.com/boydaihungst/org.freedesktop.FileManager1.common";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anninzy ];
+    platforms = lib.platforms.linux;
+  };
+})
