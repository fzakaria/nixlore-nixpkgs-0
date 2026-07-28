From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry-egui: init at 0-unstable-2026-07-10
Date: Tue, 28 Jul 2026 00:53:26 +0000
Message-ID: <546505.patch.e35a596f449c@nixpkgs.nixlore.dev>
In-Reply-To: <546505@nixpkgs.nixlore.dev>
References: <546505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546505/commits/e35a596f449cda272c3f8268736804e74f95bf9a
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinentry-egui/package.nix | 74 +++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/pi/pinentry-egui/package.nix

diff --git a/pkgs/by-name/pi/pinentry-egui/package.nix b/pkgs/by-name/pi/pinentry-egui/package.nix
new file mode 100644
index 000000000000..916ff8448c73
--- /dev/null
+++ b/pkgs/by-name/pi/pinentry-egui/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  expat,
+  fontconfig,
+  freetype,
+  libGL,
+  libxkbcommon,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pinentry-egui";
+  version = "0-unstable-2026-07-10";
+
+  src = fetchFromGitHub {
+    owner = "dsociative";
+    repo = "pinentry-egui";
+    rev = "c81bf237048f5b296488751467bb2975982d05af";
+    hash = "sha256-xUhPaXiysXbOctM3FO6WgafVPUOQ+9lP2d4U9PBxCvk=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-81W3NOQ6EOV3bMt7SYtg3AjAgmdHZ81gEtQkaOYVFIk=";
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    expat
+    fontconfig
+    freetype
+    libGL
+    libxkbcommon
+    wayland
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+  ];
+
+  postFixup = ''
+    patchelf $out/bin/pinentry-egui \
+      --add-rpath ${
+        lib.makeLibraryPath [
+          libGL
+          libxkbcommon
+          wayland
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern, native Wayland pinentry implementation for GPG using egui";
+    homepage = "https://github.com/dsociative/pinentry-egui";
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
+    maintainers = with lib.maintainers; [ colemickens ];
+    mainProgram = "pinentry-egui";
+    platforms = lib.platforms.linux;
+  };
+})
