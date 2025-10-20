From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] still: init at 0.0.7
Date: Mon, 20 Oct 2025 08:14:09 +0000
Message-ID: <453779.patch.b7767d1011b9@nixpkgs.nixlore.dev>
In-Reply-To: <453779@nixpkgs.nixlore.dev>
References: <453779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453779/commits/b7767d1011b9143d2ced04970623ee6541139684
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still is a Wayland utility that freezes the screen of a compositor until
a provided command exits. It is implemented in C and built with Meson.
---
 pkgs/by-name/st/still/package.nix | 51 +++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/st/still/package.nix

diff --git a/pkgs/by-name/st/still/package.nix b/pkgs/by-name/st/still/package.nix
new file mode 100644
index 000000000000..dfce00676101
--- /dev/null
+++ b/pkgs/by-name/st/still/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  pixman,
+  kdePackages,
+  wayland-scanner,
+  scdoc,
+}:
+
+let
+  version = "0.0.7";
+in
+stdenv.mkDerivation {
+  pname = "still";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "faergeek";
+    repo = "still";
+    tag = "v${version}";
+    hash = "sha256-tPDPEUBVfNNnTULRNuqyshfvjb1otiko3KlsAj46qRY=";
+  };
+
+  buildInputs = [
+    pixman
+    kdePackages.wayland
+    kdePackages.wayland-protocols
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    wayland-scanner
+    scdoc
+  ];
+
+  meta = {
+    description = "Freeze the screen of a Wayland compositor until a provided command exits";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/faergeek/still";
+    changelog = "https://github.com/faergeek/still/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ bbenno ];
+    mainProgram = "still";
+    platforms = lib.platforms.linux;
+  };
+}
