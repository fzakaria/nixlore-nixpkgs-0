From: "Jonas Eana" <jonas@eana.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mhalo: init at 0-unstable-2024-09-14
Date: Tue, 19 May 2026 07:46:48 +0000
Message-ID: <521851.patch.d11de1fdc183@nixpkgs.nixlore.dev>
In-Reply-To: <521851@nixpkgs.nixlore.dev>
References: <521851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521851/commits/d11de1fdc183641ec1ee47465ccdafc5974c8593
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mh/mhalo/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/mh/mhalo/package.nix

diff --git a/pkgs/by-name/mh/mhalo/package.nix b/pkgs/by-name/mh/mhalo/package.nix
new file mode 100644
index 000000000000..7a35a6aa68c6
--- /dev/null
+++ b/pkgs/by-name/mh/mhalo/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  pixman,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  tllist,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mhalo";
+  version = "0-unstable-2024-09-14";
+
+  src = fetchFromGitHub {
+    owner = "progandy";
+    repo = "mhalo";
+    rev = "3088f5152f66360828df0e7935b020f6500f540b";
+    hash = "sha256-AKardcq/vkU+bMsWSdPXQlrQgl3eer0xJdPvQvy0IVo=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    pixman
+    wayland
+    wayland-protocols
+    tllist
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Mouse highlighter for Wayland";
+    homepage = "https://github.com/progandy/mhalo";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ eana ];
+    mainProgram = "mhalo";
+  };
+})
