From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vhost-device-sound: init at 0.2.0
Date: Tue, 29 Jul 2025 14:45:17 +0000
Message-ID: <429376.patch.e8bd9e4c502b@nixpkgs.nixlore.dev>
In-Reply-To: <429376@nixpkgs.nixlore.dev>
References: <429376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429376/commits/e8bd9e4c502b7c74455e264de4331b65dc618d88
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the vhost-device programs are in a single repository and Cargo
workspace, but they do separate release tags for each one.  From this,
I'm inferring that it makes the most sense to package them separately.
---
 .../by-name/vh/vhost-device-sound/package.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/vh/vhost-device-sound/package.nix

diff --git a/pkgs/by-name/vh/vhost-device-sound/package.nix b/pkgs/by-name/vh/vhost-device-sound/package.nix
new file mode 100644
index 000000000000..6fc0353a715d
--- /dev/null
+++ b/pkgs/by-name/vh/vhost-device-sound/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  pipewire,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vhost-device-sound";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "rust-vmm";
+    repo = "vhost-device";
+    tag = "vhost-device-sound-v${finalAttrs.version}";
+    hash = "sha256-MJRjnJewT1kyy37QzjJ0OToEwdZMZkKxtbyGees/vYU=";
+  };
+
+  cargoHash = "sha256-PXJZouhPeylpqX/FLY7pmX+eV+IanRqHSwaJriXFhw8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+  buildInputs = [
+    alsa-lib
+    pipewire
+  ];
+
+  cargoBuildFlags = "-p vhost-device-sound";
+  cargoTestFlags = "-p vhost-device-sound";
+
+  # Runs dbus-daemon, which tries to load config from /etc.
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/rust-vmm/vhost-device/tree/main/vhost-device-sound";
+    description = "virtio-sound device using the vhost-user protocol";
+    license = [
+      lib.licenses.asl20
+      lib.licenses.bsd3
+    ];
+    maintainers = [ lib.maintainers.qyliss ];
+    platforms = lib.platforms.unix;
+  };
+})
