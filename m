From: "Antonio Yang" <yanganto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bar-rs: init at unstable-2025-11-19
Date: Mon, 28 Jul 2025 10:23:21 +0000
Message-ID: <429052.patch.8a547feb0ef6@nixpkgs.nixlore.dev>
In-Reply-To: <429052@nixpkgs.nixlore.dev>
References: <429052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429052/commits/8a547feb0ef69e93d4d4fbc023806dbeab64b8bf
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bar-rs/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ba/bar-rs/package.nix

diff --git a/pkgs/by-name/ba/bar-rs/package.nix b/pkgs/by-name/ba/bar-rs/package.nix
new file mode 100644
index 000000000000..ba6cbbf96353
--- /dev/null
+++ b/pkgs/by-name/ba/bar-rs/package.nix
@@ -0,0 +1,59 @@
+{
+  coreutils,
+  dbus,
+  fetchFromGitHub,
+  lib,
+  libudev-zero,
+  libxkbcommon,
+  makeWrapper,
+  openssl,
+  pkg-config,
+  pulseaudio,
+  rustPlatform,
+  wayland,
+  wireplumber,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bar-rs";
+  version = "0-unstable-2025-11-19";
+
+  src = fetchFromGitHub {
+    owner = "faervan";
+    repo = "bar-rs";
+    rev = "497e797860b6047f5ef04fac52fd89f34f5d0b6a";
+    hash = "sha256-7E/sRl7qeuuHc6F0UJ1P7C6s52v7sQTHi5C30T0o8Jc=";
+  };
+
+  cargoHash = "sha256-ll1EfZnW2+KeK8TCyn+LrLCUQCP5A0hEhhRN7b+nc8E=";
+
+  nativeBuildInputs = [
+    coreutils
+    makeWrapper
+    pkg-config
+    pulseaudio
+    wireplumber
+  ];
+
+  buildInputs = [
+    dbus
+    libudev-zero
+    libxkbcommon
+    openssl
+    pkg-config
+    wayland
+  ];
+
+  postFixup = ''
+    wrapProgram "$out/bin/bar-rs" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}"
+  '';
+
+  meta = {
+    description = "Status bar for hyprland, niri and wayfire, written in rust using iced-rs";
+    homepage = "https://github.com/faervan/bar-rs";
+    license = lib.licenses.gpl3;
+    mainProgram = "bar-rs";
+    maintainers = with lib.maintainers; [ yanganto ];
+  };
+}
