From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.keeper-pam-webrtc-rs: init at 2.2.14
Date: Tue, 08 Dec 2026 13:51:40 +0000
Message-ID: <599253.patch.710213de66e5@nixpkgs.nixlore.dev>
In-Reply-To: <599253@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253/commits/710213de66e55aaf54f019c59ab1ed9ab5ff31c8
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../keeper-pam-webrtc-rs/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix

diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
new file mode 100644
index 000000000000..c45623ed5b9f
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  pkg-config,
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
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
+  env.ZSTD_SYS_USE_PKG_CONFIG = true;
+
+  build-system = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  # sdist ships no tests
+  doCheck = false;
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
index f5d81c256f20..29afeac639a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9348,6 +9348,10 @@ self: super: with self; {
 
   keeper-mlkem = callPackage ../development/python-modules/keeper-mlkem { };
 
+  keeper-pam-webrtc-rs = callPackage ../development/python-modules/keeper-pam-webrtc-rs {
+    inherit (pkgs) zstd;
+  };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   kegtron-ble = callPackage ../development/python-modules/kegtron-ble { };
