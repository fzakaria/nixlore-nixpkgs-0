From: "wakitzinho" <236054335+wakitzinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rufix: build and install the GUI workspace member
Date: Fri, 04 Dec 2026 13:34:27 +0000
Message-ID: <597505.patch.d51390c6b973@nixpkgs.nixlore.dev>
In-Reply-To: <597505@nixpkgs.nixlore.dev>
References: <597505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597505/commits/d51390c6b9737412356d14550e9514cf24f535af
X-GitHub-Login: wakitzinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufix/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/rufix/package.nix b/pkgs/by-name/ru/rufix/package.nix
index 5fc8e29e8207..213fa1875baa 100644
--- a/pkgs/by-name/ru/rufix/package.nix
+++ b/pkgs/by-name/ru/rufix/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
@@ -79,12 +80,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
 
+  # The GUI is a workspace member; cargoInstallHook only installs the root crate.
+  cargoBuildFlags = [ "--workspace" ];
+
   nativeBuildInputs = [ pkg-config cmake wayland-protocols makeWrapper ];
   buildInputs = guiLibs;
 
   nativeCheckInputs = [ cdrtools p7zip wimlib dosfstools ];
 
   postInstall = ''
+    install -Dm755 target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/rufix-gui \
+      $out/bin/rufix-gui
     install -Dm644 $src/packaging/appimage/rufix.desktop \
       $out/share/applications/rufix.desktop
     for size in 512 256 128 64 48 32; do
