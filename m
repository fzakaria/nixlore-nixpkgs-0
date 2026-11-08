From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] velocitty: init at 1.0.7
Date: Sun, 08 Nov 2026 16:23:47 +0000
Message-ID: <584992.patch.4dfbaad414f6@nixpkgs.nixlore.dev>
In-Reply-To: <584992@nixpkgs.nixlore.dev>
References: <584992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584992/commits/4dfbaad414f693daade04ef4c3e91b4f7b292140
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocitty/package.nix | 79 +++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ve/velocitty/package.nix

diff --git a/pkgs/by-name/ve/velocitty/package.nix b/pkgs/by-name/ve/velocitty/package.nix
new file mode 100644
index 000000000000..32c5a2b19904
--- /dev/null
+++ b/pkgs/by-name/ve/velocitty/package.nix
@@ -0,0 +1,79 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gettext,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  python3,
+  python3Packages,
+  vte-gtk4,
+  wrapGAppsHook4,
+  xapp,
+  xapp-symbolic-icons,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "velocitty";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "xapp-project";
+    repo = "velocitty";
+    tag = finalAttrs.version;
+    hash = "sha256-s5i8RbZx4A+hXPj2aFZIeAqruja70/mXSqVZOQhMhaQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
+    meson
+    ninja
+    python3
+    python3Packages.wrapPython
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    python3
+    vte-gtk4
+    xapp
+  ];
+
+  pythonPath = with python3Packages; [
+    pygobject3
+    python-xapp
+    setproctitle
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "/usr/bin/python3" "python3"
+  '';
+
+  preFixup = ''
+    buildPythonPath "$out ''${pythonPath[*]}"
+    patchPythonScript $out/bin/velocitty
+
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}"
+    )
+  '';
+
+  meta = {
+    description = "Terminal emulator for Linux desktops";
+    homepage = "https://github.com/xapp-project/velocitty";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "velocitty";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.cinnamon ];
+  };
+})
