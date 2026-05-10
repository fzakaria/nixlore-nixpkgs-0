From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgsystemservice: init at 0.3.0
Date: Sun, 10 May 2026 07:18:42 +0000
Message-ID: <518607.patch.91495f48222d@nixpkgs.nixlore.dev>
In-Reply-To: <518607@nixpkgs.nixlore.dev>
References: <518607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518607/commits/91495f48222dd01d5700c8f2455f1484ab570bd9
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgsystemservice/package.nix | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/li/libgsystemservice/package.nix

diff --git a/pkgs/by-name/li/libgsystemservice/package.nix b/pkgs/by-name/li/libgsystemservice/package.nix
new file mode 100644
index 000000000000..75815ca0a408
--- /dev/null
+++ b/pkgs/by-name/li/libgsystemservice/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  polkit,
+  gobject-introspection,
+  gi-docgen,
+  vala,
+  systemd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libgsystemservice";
+  version = "0.3.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "pwithnall";
+    repo = "libgsystemservice";
+    rev = finalAttrs.version;
+    hash = "sha256-e7Wq/KCY/06bp+Ub8aK3LmJrKvj+UWbh0so6EatG8OQ=";
+  };
+
+  mesonFlags = [
+    "-Dgtk_doc=false"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    gi-docgen
+    vala
+  ];
+
+  buildInputs = [
+    polkit
+    systemd
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  meta = {
+    description = "LibGSystemService";
+    homepage = "https://gitlab.gnome.org/pwithnall/libgsystemservice";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ tbutter ];
+    platforms = lib.platforms.unix;
+  };
+})
