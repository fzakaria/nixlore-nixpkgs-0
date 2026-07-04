From: "Ali Abrar" <ali.abrar@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waynav: init at 1.0.1, maintainers: add ali-abrar
Date: Sat, 04 Jul 2026 20:00:18 +0000
Message-ID: <538474.patch.26a56f96fc83@nixpkgs.nixlore.dev>
In-Reply-To: <538474@nixpkgs.nixlore.dev>
References: <538474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538474/commits/26a56f96fc83a89d7074bb510e6dcfaedac44f11
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waynav is a keyboard-driven grid mouse navigator for Wayland, a
from-scratch rewrite of keynav for wlroots-compatible compositors.
Tested on niri.

repo: https://github.com/kovetskiy/waynav
---
 maintainers/maintainer-list.nix    |  5 +++
 pkgs/by-name/wa/waynav/package.nix | 56 ++++++++++++++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/wa/waynav/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b173625d8611..7e2b406c2dfa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1416,6 +1416,11 @@
       }
     ];
   };
+  ali-abrar = {
+    name = "Ali Abrar";
+    github = "ali-abrar";
+    githubId = 7432518;
+  };
   alinnow = {
     name = "Alin";
     email = "alin@alin.ovh";
diff --git a/pkgs/by-name/wa/waynav/package.nix b/pkgs/by-name/wa/waynav/package.nix
new file mode 100644
index 000000000000..1c28eaa85723
--- /dev/null
+++ b/pkgs/by-name/wa/waynav/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libxkbcommon,
+  cairo,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "waynav";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "kovetskiy";
+    repo = "waynav";
+    rev = finalAttrs.version;
+    hash = "sha256-0bRVGJ1Go7lKg9iATNOsF2l1APsN4bVrkw5HAIGyw9g=";
+  };
+
+  strictDeps = true;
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
+    wayland
+    wayland-protocols
+    libxkbcommon
+    cairo
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Keyboard-driven grid mouse navigator for Wayland, a keynav rewrite";
+    homepage = "https://github.com/kovetskiy/waynav";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ali-abrar ];
+    inherit (wayland.meta) platforms;
+    mainProgram = "waynav";
+  };
+})
