From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unfold: init at 1.0.3
Date: Sun, 08 Nov 2026 16:23:46 +0000
Message-ID: <584992.patch.062ebd4b8c33@nixpkgs.nixlore.dev>
In-Reply-To: <584992@nixpkgs.nixlore.dev>
References: <584992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584992/commits/062ebd4b8c33319d055bbe6e27e4195bdd70ff2d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unfold/package.nix | 81 ++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/un/unfold/package.nix

diff --git a/pkgs/by-name/un/unfold/package.nix b/pkgs/by-name/un/unfold/package.nix
new file mode 100644
index 000000000000..bf397cdffe02
--- /dev/null
+++ b/pkgs/by-name/un/unfold/package.nix
@@ -0,0 +1,81 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  _7zz,
+  desktop-file-utils,
+  gettext,
+  gobject-introspection,
+  gtk3,
+  meson,
+  ninja,
+  python3,
+  python3Packages,
+  wrapGAppsHook3,
+  xapp,
+  xapp-symbolic-icons,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unfold";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "xapp-project";
+    repo = "unfold";
+    tag = finalAttrs.version;
+    hash = "sha256-PPJ7jbmTgHtX817YvqhumWcPeuY8eIQRvJ3Yi8Gez8s=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    gettext
+    gobject-introspection
+    meson
+    ninja
+    python3
+    python3Packages.wrapPython
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    python3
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
+
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ _7zz ]}"
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
+      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}"
+    )
+
+    wrapGApp $out/share/nemo/actions/unfold-compress-visible
+  '';
+
+  meta = {
+    description = "Archive manager for Linux desktops";
+    homepage = "https://github.com/xapp-project/unfold";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "unfold";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.cinnamon ];
+  };
+})
