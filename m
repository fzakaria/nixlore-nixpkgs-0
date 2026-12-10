From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.keeper-pam-webrtc-rs: init at 2.2.14
Date: Thu, 10 Dec 2026 17:36:06 +0000
Message-ID: <600436.patch.1a771e1b4afc@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/1a771e1b4afcad3ee8cf0857e13e5ef738bf6870
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../keeper-pam-webrtc-rs/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix

diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
new file mode 100644
index 000000000000..c2bff758c51e
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pkg-config,
+  rustPlatform,
+  zstd,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "keeper-pam-webrtc-rs";
+  version = "2.2.14";
+  pyproject = true;
+
+  # no public source repository
+  src = fetchPypi {
+    pname = "keeper_pam_webrtc_rs";
+    inherit (finalAttrs) version;
+    hash = "sha256-DRNlEPNFKnsuNwW/sG/rxbdMRGIQJB3JEQsmm146k+g=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Yzi/M5QzXaAMh/WXr9SRNJHnjBxVu/Ygir/x3IHH5mk=";
+  };
+
+  buildInputs = [ zstd ];
+
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
+  build-system = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  pythonImportsCheck = [ "keeper_pam_webrtc_rs" ];
+
+  meta = {
+    description = "WebRTC-based secure tunneling for Keeper PAM";
+    homepage = "https://pypi.org/project/keeper-pam-webrtc-rs/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71302b59f06f..7b30d48db25f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9352,6 +9352,10 @@ self: super: with self; {
 
   keeper-mlkem = callPackage ../development/python-modules/keeper-mlkem { };
 
+  keeper-pam-webrtc-rs = callPackage ../development/python-modules/keeper-pam-webrtc-rs {
+    inherit (pkgs) zstd;
+  };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   kegtron-ble = callPackage ../development/python-modules/kegtron-ble { };
