From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] wayland-colorbar: init at 0.1.1
Date: Sat, 18 Jul 2026 08:41:45 +0000
Message-ID: <543162.patch.70ab1a36bb47@nixpkgs.nixlore.dev>
In-Reply-To: <543162@nixpkgs.nixlore.dev>
References: <543162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543162/commits/70ab1a36bb474b424ee06282600a6c53627a757f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4fadc4ac82db3ebef667ea898fade07387ef080)
---
 pkgs/by-name/wa/wayland-colorbar/package.nix | 49 ++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayland-colorbar/package.nix

diff --git a/pkgs/by-name/wa/wayland-colorbar/package.nix b/pkgs/by-name/wa/wayland-colorbar/package.nix
new file mode 100644
index 000000000000..96a17b666343
--- /dev/null
+++ b/pkgs/by-name/wa/wayland-colorbar/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  cmake,
+  libffi,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wayland-colorbar";
+  version = "0.1.1";
+
+  src = fetchFromCodeberg {
+    owner = "Pandapip1";
+    repo = "wayland-colorbar";
+    tag = finalAttrs.version;
+    hash = "sha256-QaJWx5/DkxSc53BFufJwxYwwsJNSV2mYV5EjbFDmx3c=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wayland-scanner
+  ];
+  buildInputs = [
+    libffi
+    wayland
+    wayland-protocols
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A simple wayland client that can be used for testing";
+    homepage = "https://codeberg.org/Pandapip1/wayland-colorbar";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    mainProgram = "wayland-colorbar";
+    platforms = lib.platforms.unix;
+  };
+})
