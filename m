From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] antec-flux-pro: init at 1.0
Date: Thu, 23 Oct 2025 04:28:28 +0000
Message-ID: <454768.patch.447af150ede7@nixpkgs.nixlore.dev>
In-Reply-To: <454768@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768/commits/447af150ede728df2f416d951307134324fe3964
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antec-flux-pro/package.nix | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/an/antec-flux-pro/package.nix

diff --git a/pkgs/by-name/an/antec-flux-pro/package.nix b/pkgs/by-name/an/antec-flux-pro/package.nix
new file mode 100644
index 000000000000..1d779f20f5ac
--- /dev/null
+++ b/pkgs/by-name/an/antec-flux-pro/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  lm_sensors,
+  usbutils,
+  udevCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "antec-flux-pro";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "Reikooters";
+    repo = "antec-flux-pro-display";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1omQVWSIrwQIsB+pfhDz0N8A3T/qMRBlLseBxANMS9c=";
+  };
+  cargoHash = "sha256-GR/ZcT1v1Tv4KAfD+IldhkYwz0kaT/lhN6wXtMbmO9o=";
+
+  buildInputs = [
+    lm_sensors
+    usbutils
+  ];
+
+  nativeBuildInputs = [
+    udevCheckHook
+  ];
+
+  outputs = [
+    "out"
+    "udev"
+  ];
+
+  udevRules = ''
+    SUBSYSTEM=="usb", ATTR{idVendor}=="2022", ATTR{idProduct}=="0522", GROUP="plugdev", TAG+="uaccess"
+  '';
+
+  passAsFile = [ "udevRules" ];
+
+  postInstall = ''
+    install -Dm644 "$udevRulesPath" $udev/lib/udev/rules.d/70-antec-flux-pro.rules
+  '';
+
+  meta = {
+    homepage = "https://github.com/Reikooters/antec-flux-pro-display";
+    description = "Antec Flux Pro Hardware Display Service";
+    mainProgram = "antec-flux-pro-display";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.kruziikrel13 ];
+  };
+})
