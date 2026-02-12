From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayle: init at 0-unstable-2026-02-12
Date: Thu, 12 Feb 2026 23:45:50 +0000
Message-ID: <489957.patch.8a316a0c6cad@nixpkgs.nixlore.dev>
In-Reply-To: <489957@nixpkgs.nixlore.dev>
References: <489957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489957/commits/8a316a0c6cadf92cd84e007f8760b68779b39efe
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayle/package.nix | 81 +++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayle/package.nix

diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
new file mode 100644
index 000000000000..4fa42d781566
--- /dev/null
+++ b/pkgs/by-name/wa/wayle/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+
+  clang,
+  llvmPackages,
+  pkg-config,
+
+  cacert,
+  dbus,
+  fftw,
+  gdk-pixbuf,
+  glib,
+  gtk4,
+  gtk4-layer-shell,
+  libnotify,
+  libxkbcommon,
+  pipewire,
+  pulseaudio,
+  wayland,
+
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wayle";
+  version = "0-unstable-2026-02-12";
+  src = fetchFromGitHub {
+    owner = "Jas-SinghFSU";
+    repo = "wayle";
+    rev = "370f5caaa63704e02a2ba128e47cb8d06767804e";
+    hash = "sha256-1aW6JgMEIyFN29iALrY02HcpV+gw0ICyg2XrJifX7Nc=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-yM39WIKDTmXWLF4RU5Y3NZNa1qlA0QsBodtFBb0bYZs=";
+
+  cargoInstallFlags = [
+    "--path"
+    "wayle"
+    "--path"
+    "crates/wayle-shell"
+  ];
+
+  nativeBuildInputs = [
+    clang
+    llvmPackages.libclang
+    pkg-config
+  ];
+
+  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+
+  buildInputs = [
+    cacert
+    dbus
+    fftw
+    gdk-pixbuf
+    glib
+    gtk4
+    gtk4-layer-shell
+    libnotify
+    libxkbcommon
+    pipewire
+    pulseaudio
+    wayland
+  ];
+
+  doCheck = false; # skip GUI tests that require fonts etc.
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Wayland Elements - A compositor agnostic shell with extensive customization ";
+    homepage = "https://github.com/Jas-SinghFSU/wayle";
+    maintainers = with lib.maintainers; [ lykos153 ];
+    license = lib.licenses.mit;
+  };
+})
