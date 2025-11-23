From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprproxlock: init at 0.1.1
Date: Sun, 23 Nov 2025 13:05:08 +0000
Message-ID: <464260.patch.1ccac2805fa1@nixpkgs.nixlore.dev>
In-Reply-To: <464260@nixpkgs.nixlore.dev>
References: <464260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464260/commits/1ccac2805fa1a786a8ccf5c0628304a2dde6d31d
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `hyprproxlock` to Nixpkgs for Hyprland Bluetooth-based proxmity
automatic locking.
---
 pkgs/by-name/hy/hyprproxlock/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprproxlock/package.nix

diff --git a/pkgs/by-name/hy/hyprproxlock/package.nix b/pkgs/by-name/hy/hyprproxlock/package.nix
new file mode 100644
index 000000000000..6fb6c49d8d9c
--- /dev/null
+++ b/pkgs/by-name/hy/hyprproxlock/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  dbus,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hyprproxlock";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Da4ndo";
+    repo = "hyprproxlock";
+    tag = finalAttrs.version;
+    hash = "sha256-EoMxYMQBRP1fDfUorrkrgKDrVI88Ctusp2+1a7tnSU0=";
+  };
+
+  cargoHash = "sha256-rBZ3acHStmUzEU+lsFhNYvLVPeeZe6P+4OHyxHRe4CU=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/Da4ndo/hyprproxlock";
+    description = "Proximity-based daemon for Hyprland that triggers screen locking and unlocking through hyprlock based on Bluetooth device proximity";
+    longDescription = ''
+      A proximity-based daemon for Hyprland that triggers screen locking and unlocking through hyprlock based on Bluetooth device proximity.
+      It monitors connected devices' signal strength to automatically control your screen lock state.
+    '';
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ shymega ];
+    mainProgram = "hyprproxlock";
+  };
+})
