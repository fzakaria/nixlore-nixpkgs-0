From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wooz: init at 0-unstable-2025-10-08
Date: Wed, 22 Oct 2025 05:30:44 +0000
Message-ID: <454447.patch.7313e8486ff7@nixpkgs.nixlore.dev>
In-Reply-To: <454447@nixpkgs.nixlore.dev>
References: <454447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454447/commits/7313e8486ff77a41d233f74fbd1ef9ddb5dacdda
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wooz/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/wo/wooz/package.nix

diff --git a/pkgs/by-name/wo/wooz/package.nix b/pkgs/by-name/wo/wooz/package.nix
new file mode 100644
index 000000000000..1e7a5109891b
--- /dev/null
+++ b/pkgs/by-name/wo/wooz/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  meson,
+  ninja,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+}:
+stdenv.mkDerivation {
+  pname = "wooz";
+
+  # Using latest master, until at least https://github.com/negrel/wooz/issues/11 is resolved in some release after 0.1.0
+  version = "0-unstable-2025-10-08";
+
+  src = fetchFromGitHub {
+    owner = "negrel";
+    repo = "wooz";
+    rev = "cd8bc6092462d438f6497c016b7e79115c4b4723";
+    hash = "sha256-ViAXu/13I4dTHWj7v10XVaOVXkf8682hPYyETzhGFzA=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+  ];
+
+  meta = {
+    description = "Zoom / magnifier utility for wayland compositors";
+    homepage = "https://github.com/negrel/wooz";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ samuela ];
+    platforms = lib.platforms.linux;
+    mainProgram = "wooz";
+  };
+}
