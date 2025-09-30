From: "=" <oncaged@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlax: init at 1.3.2
Date: Tue, 30 Sep 2025 13:28:16 +0000
Message-ID: <447482.patch.e4d4cfae705c@nixpkgs.nixlore.dev>
In-Reply-To: <447482@nixpkgs.nixlore.dev>
References: <447482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447482/commits/e4d4cfae705cf7b17c6cb50e9e30732f4bf58800
X-GitHub-Login: oncaged
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlax/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprlax/package.nix

diff --git a/pkgs/by-name/hy/hyprlax/package.nix b/pkgs/by-name/hy/hyprlax/package.nix
new file mode 100644
index 000000000000..1b94de46a915
--- /dev/null
+++ b/pkgs/by-name/hy/hyprlax/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  pkg-config,
+  fetchFromGitHub,
+  hyprland,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  mesa,
+  libGL,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hyprlax";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "sandwichfarm";
+    repo = "hyprlax";
+    tag = "v${version}";
+    hash = "sha256-NoXoYxrQREL8eTN7vdEDzkoUwJxw3c+ujmDAA4dXgiM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    mesa
+    libGL
+  ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Smooth parallax wallpaper animations for Hyprland";
+    homepage = "https://github.com/sandwichfarm/hyprlax";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.oncaged ];
+
+    inherit (hyprland.meta) platforms;
+  };
+}
