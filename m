From: "wakitzinho" <236054335+wakitzinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rufix: init at 0.2.0
Date: Fri, 04 Dec 2026 13:34:24 +0000
Message-ID: <597505.patch.ff1b06c63294@nixpkgs.nixlore.dev>
In-Reply-To: <597505@nixpkgs.nixlore.dev>
References: <597505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597505/commits/ff1b06c632947f8f79318c4607b64d948f3080ce
X-GitHub-Login: wakitzinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufix/package.nix | 63 +++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ru/rufix/package.nix

diff --git a/pkgs/by-name/ru/rufix/package.nix b/pkgs/by-name/ru/rufix/package.nix
new file mode 100644
index 000000000000..fa09bcd02306
--- /dev/null
+++ b/pkgs/by-name/ru/rufix/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  cmake,
+  wayland-protocols,
+  wayland,
+  libxkbcommon,
+  libxcb,
+  libx11,
+  vulkan-loader,
+  fontconfig,
+  freetype,
+  openssl,
+  zstd,
+  alsa-lib,
+  glib,
+  cdrtools,
+  p7zip,
+  wimlib,
+  dosfstools,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "rufix";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "LarpEnterprises";
+    repo = "rufix";
+    rev = "v${version}";
+    hash = "sha256-H49jFvA9/faK45AGhbvKwDlkzHoLp/Aoc6YnR7Yr8SE=";
+  };
+
+  cargoLock.lockFile = "${src}/Cargo.lock";
+
+  nativeBuildInputs = [ pkg-config cmake wayland-protocols ];
+  buildInputs = [
+    wayland
+    libxkbcommon
+    libxcb
+    libx11
+    vulkan-loader
+    fontconfig
+    freetype
+    openssl
+    zstd
+    alsa-lib
+    glib
+  ];
+
+  nativeCheckInputs = [ cdrtools p7zip wimlib dosfstools ];
+
+  meta = {
+    description = "Linux Rufus-like bootable Windows USB creator with unattended setup studio";
+    homepage = "https://github.com/LarpEnterprises/rufix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wakitzinho ];
+    mainProgram = "rufix";
+    platforms = [ "x86_64-linux" ];
+  };
+}
