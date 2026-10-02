From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvfs: init at 0.1.0-unstable-2026-09-09
Date: Fri, 02 Oct 2026 12:25:14 +0000
Message-ID: <569426.patch.638bfef817b2@nixpkgs.nixlore.dev>
In-Reply-To: <569426@nixpkgs.nixlore.dev>
References: <569426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569426/commits/638bfef817b2a75f05075fca68b145aef40e3c55
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvfs/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/op/openvfs/package.nix

diff --git a/pkgs/by-name/op/openvfs/package.nix b/pkgs/by-name/op/openvfs/package.nix
new file mode 100644
index 000000000000..11f8d96855fd
--- /dev/null
+++ b/pkgs/by-name/op/openvfs/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  fuse3,
+  kdePackages,
+  nix-update-script,
+  nlohmann_json,
+  qt6,
+}:
+#
+stdenv.mkDerivation {
+  pname = "openvfs";
+  version = "0.1.0-unstable-2026-09-09";
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "opencloud-eu";
+    repo = "openvfs";
+    rev = "56fc0514d09875f0ab8c754d8242318ab47e584f";
+    hash = "sha256-NeIuatnvTCHakZU1JhwuX4euXevXNglmEdrH0QaYqYg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    fuse3
+    kdePackages.extra-cmake-modules
+    nlohmann_json
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Virtual Filesystem Layer for cloud storages for the free desktop (FUSE based files-on-demand)";
+    longDescription = ''
+      On desktop systems the default config should be linked to avoid that file managers download all files when indexing directories and creating thumbnails:
+
+      ```nix
+      environment.etc."xdg/openvfs/config.json".source = "''${pkgs.openvfs}/etc/xdg/openvfs/config.json";
+      ```
+    '';
+    homepage = "https://github.com/opencloud-eu/openvfs";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "openvfs";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    platforms = lib.platforms.linux;
+  };
+}
