From: "Amodio" <jacques@boscq.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] labar: init at 1.6.0
Date: Tue, 21 Apr 2026 05:57:34 +0000
Message-ID: <511988.patch.00600aaf8ce4@nixpkgs.nixlore.dev>
In-Reply-To: <511988@nixpkgs.nixlore.dev>
References: <511988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511988/commits/00600aaf8ce4216de0516d0a91d91883e593b8e2
X-GitHub-Login: Amodio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labar/package.nix | 71 +++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/la/labar/package.nix

diff --git a/pkgs/by-name/la/labar/package.nix b/pkgs/by-name/la/labar/package.nix
new file mode 100644
index 000000000000..ce0d2cb1210e
--- /dev/null
+++ b/pkgs/by-name/la/labar/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  meson,
+  ninja,
+  pkg-config,
+  scdoc,
+  wayland-scanner,
+
+  # buildInputs
+  cairo,
+  librsvg,
+  alsa-lib,
+  gtk4,
+  wayland,
+  wayland-protocols,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "labar";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "Amodio";
+    repo = "${finalAttrs.pname}";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-eXizGL7etaBBp8gO2FCruDqbMh+jpUlPrYbzhSJEJh0=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    cairo
+    librsvg
+    alsa-lib
+    gtk4
+    wayland
+    wayland-protocols
+  ];
+
+  mesonBuildType = "release";
+
+  mesonFlags = [
+    "-Db_sanitize=none"
+  ];
+
+  meta = {
+    homepage = "https://github.com/Amodio/labar";
+    description = "Launch bar for Wayland";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "${finalAttrs.pname}";
+    inherit (wayland.meta) platforms;
+    maintainers = with lib.maintainers; [ amodio ];
+  };
+})
