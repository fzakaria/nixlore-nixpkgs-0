From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gnome-ponytail-daemon: init at 0.0.12
Date: Fri, 27 Mar 2026 11:11:37 +0000
Message-ID: <504020.patch.8c7af2413f8b@nixpkgs.nixlore.dev>
In-Reply-To: <504020@nixpkgs.nixlore.dev>
References: <504020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504020/commits/8c7af2413f8bbde9bdd3e3fd746f26a1bde8cd3b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../gn/gnome-ponytail-daemon/package.nix      | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-ponytail-daemon/package.nix

diff --git a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
new file mode 100644
index 000000000000..e4eb267ffc4f
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+
+  glib,
+  meson,
+  ninja,
+  pkg-config,
+
+  systemd,
+  libei,
+  libxkbcommon,
+
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-ponytail-daemon";
+  version = "0.0.12";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "ofourdan";
+    repo = "gnome-ponytail-daemon";
+    tag = finalAttrs.version;
+    hash = "sha256-TfRH2sSkcMNU2ee8nAPiCQ1QZwB2iPgNcNZ9+h5qEgw=";
+  };
+
+  buildInputs = [
+    glib
+    systemd
+    libei
+    libxkbcommon
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    dbus-python
+    pygobject3
+  ];
+
+  postPatch = ''
+    # Prevent Meson from trying to install the systemd service into the read-only systemd package store path.
+    # We redirect it to the derivation's $out/lib/systemd/user instead.
+    for file in meson.build src/meson.build; do
+      if [ -f "$file" ]; then
+        sed -i "s|systemd_dep.get_pkgconfig_variable('systemduserunitdir')|join_paths(get_option('prefix'), 'lib', 'systemd', 'user')|g" "$file"
+      fi
+    done
+  '';
+
+  meta = {
+    description = "A daemon to provide screen casting and remote desktop for testing";
+    homepage = "https://gitlab.gnome.org/ofourdan/gnome-ponytail-daemon";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    mainProgram = "gnome-ponytail-daemon";
+    platforms = lib.platforms.linux;
+  };
+})
