From: "Hennie Marais" <hennie@sulimo.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kairpods: init at 0.2.0
Date: Sat, 18 Oct 2025 08:37:35 +0000
Message-ID: <453160.patch.261248b850a5@nixpkgs.nixlore.dev>
In-Reply-To: <453160@nixpkgs.nixlore.dev>
References: <453160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453160/commits/261248b850a5cfab9a179777d65dd30c6fb1e3ea
X-GitHub-Login: hjsmarais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kairpods/package.nix | 58 ++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ka/kairpods/package.nix

diff --git a/pkgs/by-name/ka/kairpods/package.nix b/pkgs/by-name/ka/kairpods/package.nix
new file mode 100644
index 000000000000..004ae7a179da
--- /dev/null
+++ b/pkgs/by-name/ka/kairpods/package.nix
@@ -0,0 +1,58 @@
+{
+  rustPlatform,
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  dbus,
+  bluez,
+  kdePackages,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kairpods";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "can1357";
+    repo = "kAirPods";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+FifFWwd4aAEk5ihDGVbTrW8f3AVnPZwBoPgM6VECu0=";
+  };
+
+  cargoHash = "sha256-y/WO0y3IPdhXOnsa+//HLXWEk7gs+MH0K62QUcnveiw=";
+
+  sourceRoot = "${src.name}/service";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    bluez
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plasma/plasmoids
+    cp -r ../plasmoid $out/share/plasma/plasmoids/org.kairpods.plasma
+
+    install -Dm755 "target/${stdenv.hostPlatform.config}/release/kairpodsd" $out/bin/kairpodsd
+
+    mkdir -p $out/lib/systemd/user
+    substitute systemd/user/kairpodsd.service \
+      $out/lib/systemd/user/kairpodsd.service \
+      --replace-fail /usr/bin/kairpodsd $out/bin/kairpodsd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Native AirPods® integration for KDE Plasma 6 powered by a modern, low-latency Rust backend.";
+    homepage = "https://github.com/can1357/kAirPods";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ hjsmarais ];
+    inherit (kdePackages.kwindowsystem.meta) platforms;
+  };
+})
