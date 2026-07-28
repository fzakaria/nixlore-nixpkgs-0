From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miru: init at 0.5.0
Date: Tue, 28 Jul 2026 14:18:03 +0000
Message-ID: <546705.patch.472506b846ce@nixpkgs.nixlore.dev>
In-Reply-To: <546705@nixpkgs.nixlore.dev>
References: <546705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546705/commits/472506b846ce0512fa74308a5a2aeb49a8c55d0f
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

miru: init at 0.5.0

miru: init at 0.5.0

miru: edit desc
---
 pkgs/by-name/mi/miru/package.nix | 56 ++++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix       |  1 -
 2 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/mi/miru/package.nix

diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
new file mode 100644
index 000000000000..a10e35d76a24
--- /dev/null
+++ b/pkgs/by-name/mi/miru/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  cmake,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wayland,
+  wayland-protocols,
+  libffi,
+  libGL,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "miru";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "Vaishnav-Sabari-Girish";
+    repo = "miru";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pByU5wszZG0eh8f85XvSly4jzFwskd+IvUH+yBQRMVA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    libffi
+    libGL
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland-native screen magnifier and cursor spotlight tool";
+    homepage = "https://codeberg.org/Vaishnav-Sabari-Girish/miru";
+    changelog = "https://codeberg.org/Vaishnav-Sabari-Girish/miru/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yvnth ];
+    platforms = lib.platforms.linux;
+    mainProgram = "miru-daemon";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 36e5893c29bb..fbf112eb8ac2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1562,7 +1562,6 @@ mapAliases {
   minio_legacy_fs = throw "'minio_legacy_fs' has been removed. Users should migrate to alternatives such as Garage, SeaweedFS, or Ceph. S3-compatible clients such as rclone can be used to move data."; # Added 2026-02-02
   minizincide = warnAlias "'minizincide' has been renamed to 'minizinc-ide'" minizinc-ide; # Added 2026-01-03
   minizip2 = throw "'minizip2' has been renamed to/replaced by 'minizip-ng'"; # Converted to throw 2025-10-27
-  miru = throw "'miru' has been removed due to lack maintenance"; # Added 2025-08-21
   mkYarnModules = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   mkYarnPackage = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   mlir_16 = throw "mlir_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
