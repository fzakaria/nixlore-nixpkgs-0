From: "sharno" <sharnoby3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pkgs/by-name/za/zagel: init at 0.3.0
Date: Wed, 25 Feb 2026 04:23:20 +0000
Message-ID: <493906.patch.f26d6815dc62@nixpkgs.nixlore.dev>
In-Reply-To: <493906@nixpkgs.nixlore.dev>
References: <493906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493906/commits/f26d6815dc628b98f7a666a76520a5d3f82ceb96
X-GitHub-Login: sharno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zagel/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/za/zagel/package.nix

diff --git a/pkgs/by-name/za/zagel/package.nix b/pkgs/by-name/za/zagel/package.nix
new file mode 100644
index 000000000000..d6c38dbdb967
--- /dev/null
+++ b/pkgs/by-name/za/zagel/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchurl,
+  pkg-config,
+  wayland,
+  libxkbcommon,
+  libX11,
+  libXcursor,
+  libXi,
+  libXinerama,
+  libXrandr,
+  libxcb,
+  udev,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zagel";
+  version = "0.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/sharno/zagel/archive/refs/tags/v${finalAttrs.version}.tar.gz";
+    hash = "sha256-xzeHw0vckTLnbZi6/tYuqmJPZ+oKFaAh2KEO5RoZAiY=";
+  };
+
+  cargoLock.lockFile = ./Cargo.lock;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    wayland
+    libxkbcommon
+    libX11
+    libXcursor
+    libXi
+    libXinerama
+    libXrandr
+    libxcb
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    udev
+  ];
+
+  meta = {
+    description = "Desktop REST workbench with .http/.env collections and persisted state.";
+    homepage = "https://github.com/sharno/zagel";
+    changelog = "https://github.com/sharno/zagel/releases/tag/v${finalAttrs.version}";
+    mainProgram = "zagel";
+    license = [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
