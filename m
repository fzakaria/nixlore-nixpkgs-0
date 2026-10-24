From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] superlight: init at 1.0.1
Date: Sat, 24 Oct 2026 11:35:21 +0000
Message-ID: <578293.patch.a6dd08e084a2@nixpkgs.nixlore.dev>
In-Reply-To: <578293@nixpkgs.nixlore.dev>
References: <578293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578293/commits/a6dd08e084a2da759949e99ed12b200c98726be4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superlight/package.nix | 88 ++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/su/superlight/package.nix

diff --git a/pkgs/by-name/su/superlight/package.nix b/pkgs/by-name/su/superlight/package.nix
new file mode 100644
index 000000000000..1495d0cbb8aa
--- /dev/null
+++ b/pkgs/by-name/su/superlight/package.nix
@@ -0,0 +1,88 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cairo,
+  flatpak,
+  glib,
+  gobject-introspection,
+  gtk3,
+  hwdata,
+  libdrm,
+  meson,
+  ninja,
+  python3,
+  python3Packages,
+  upower,
+  wrapGAppsHook3,
+  xapp,
+  xapp-symbolic-icons,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "superlight";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "xapp-project";
+    repo = "superlight";
+    tag = finalAttrs.version;
+    hash = "sha256-HgGoWUc6hhWOZjnBsWSqfmdzQ2/Q4HOoe0o+j7NTpo0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    python3
+    python3Packages.wrapPython
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    cairo
+    flatpak
+    glib
+    gtk3
+    python3
+    upower
+    xapp
+  ];
+
+  pythonPath = with python3Packages; [
+    pycairo
+    pygobject3
+    python-xapp
+    setproctitle
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "/usr/bin/python3" "python3"
+
+    substituteInPlace superlight/common_proc.py \
+      --replace-fail "/usr/share/libdrm/amdgpu.ids" "${libdrm}/share/libdrm/amdgpu.ids" \
+      --replace-fail "/usr/share/hwdata/pci.ids" "${hwdata}/share/hwdata/pci.ids"
+  '';
+
+  preFixup = ''
+    buildPythonPath "$out ''${pythonPath[*]}"
+
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
+      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}"
+    )
+  '';
+
+  meta = {
+    description = "System monitor for Linux desktops";
+    mainProgram = "superlight";
+    homepage = "https://github.com/xapp-project/superlight";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.cinnamon ];
+  };
+})
