From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gardendevd: init at 0.2
Date: Fri, 05 Jun 2026 22:09:42 +0000
Message-ID: <528606.patch.82ac1c75d1a5@nixpkgs.nixlore.dev>
In-Reply-To: <528606@nixpkgs.nixlore.dev>
References: <528606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528606/commits/82ac1c75d1a503ecef9d15485d0c2b41807883b0
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gardendevd/package.nix | 77 ++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ga/gardendevd/package.nix

diff --git a/pkgs/by-name/ga/gardendevd/package.nix b/pkgs/by-name/ga/gardendevd/package.nix
new file mode 100644
index 000000000000..adf591b109f6
--- /dev/null
+++ b/pkgs/by-name/ga/gardendevd/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  nix-update-script,
+  acl,
+  elogind,
+  meson,
+  ninja,
+  pkg-config,
+  util-linux,
+  kmod,
+  uaccessSupport ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gardendevd";
+  version = "0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "Gardenhouse";
+    repo = "gardendevd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aEG2QIRFH3F5tXBD1U+6SNmOpUMHgdhH7AXwyGGrilI=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals uaccessSupport [
+    acl
+    elogind
+  ];
+
+  mesonFlags = [
+    "-Dopenrc=disabled"
+    (lib.mesonEnable "uaccess" uaccessSupport)
+  ];
+
+  postPatch = ''
+    substituteInPlace src/rules-builtin.c \
+      --replace-fail "/sbin/blkid" "${util-linux}/bin/blkid" \
+      --replace-fail "/sbin/modprobe" "${kmod}/bin/modprobe"
+    substituteInPlace src/rules-parse.c \
+      --replace-fail "/usr/lib/udev/rules.d" "$out/lib/udev/rules.d"
+    substituteInPlace src/spawn.c \
+      --replace-fail "/usr/lib/udev/" "$out/lib/udev/"
+
+    patchShebangs scripts/
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://codeberg.org/Gardenhouse/gardendevd";
+    description = "Udev daemon running on top of mdevd to replace systemd-udev";
+    longDescription = ''
+      Gardendevd is a udev-compatible daemon that processes device
+      events from the Linux kernel. It is designed to be a lightweight
+      and flexible alternative to systemd-udevd, leveraging mdevd for
+      device node creation and firmware loading.
+    '';
+    maintainers = with lib.maintainers; [
+      aanderse
+      choco98
+    ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+  };
+})
