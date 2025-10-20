From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icesprog: init 1.1b
Date: Mon, 20 Oct 2025 01:05:30 +0000
Message-ID: <453669.patch.beceaec1c104@nixpkgs.nixlore.dev>
In-Reply-To: <453669@nixpkgs.nixlore.dev>
References: <453669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453669/commits/beceaec1c1046bfdcf215dbaada17d5ec9183e02
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icesprog/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ic/icesprog/package.nix

diff --git a/pkgs/by-name/ic/icesprog/package.nix b/pkgs/by-name/ic/icesprog/package.nix
new file mode 100644
index 000000000000..a453534f7820
--- /dev/null
+++ b/pkgs/by-name/ic/icesprog/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  gnumake,
+  pkg-config,
+  libusb1,
+  hidapi,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "icesprog";
+  version = "1.1b";
+
+  src = fetchFromGitHub {
+    owner = "wuxx";
+    repo = "icesugar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LGmT+GEZvo0oxmr2kMfSztutnguPpNt2QJfVyBJo82w=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/tools/src";
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gnumake
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libusb1
+    hidapi
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin icesprog
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "iCESugar FPGA flash utility";
+    mainProgram = "icesprog";
+    license = with lib.licenses; [ gpl2Only ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    homepage = "https://github.com/wuxx/icesugar";
+  };
+})
