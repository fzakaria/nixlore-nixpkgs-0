From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rfc-reader: init at 0.11.2
Date: Tue, 07 Apr 2026 14:53:00 +0000
Message-ID: <507630.patch.328d77a8bb36@nixpkgs.nixlore.dev>
In-Reply-To: <507630@nixpkgs.nixlore.dev>
References: <507630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507630/commits/328d77a8bb36980144d9124a634a31c4d7772717
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added __structuredAttrs since lint was failing
---
 pkgs/by-name/rf/rfc-reader/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/rf/rfc-reader/package.nix

diff --git a/pkgs/by-name/rf/rfc-reader/package.nix b/pkgs/by-name/rf/rfc-reader/package.nix
new file mode 100644
index 000000000000..6a0f5d646f62
--- /dev/null
+++ b/pkgs/by-name/rf/rfc-reader/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  nix-update-script,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rfc-reader";
+  version = "0.11.2";
+
+  src = fetchFromGitHub {
+    owner = "ozan2003";
+    repo = "rfc_reader";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hm8BVIMxRlyiVptvuS8vk2eO3hHboj5CRefWcMEhzvs=";
+  };
+
+  cargoHash = "sha256-ro0BVMbShxo/EsPBOCBOgYDsOkDnxpyTZlk2eAJ2IWA=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    # The version command triggers logging unconditionally, have to create a temp directory
+    command = "HOME=$(mktemp -d) rfc_reader --version";
+  };
+
+  meta = {
+    description = "RFC viewer with TUI";
+    homepage = "https://github.com/ozan2003/rfc_reader";
+    changelog = "https://github.com/ozan2003/rfc_reader/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frantathefranta ];
+    mainProgram = "rfc_reader";
+  };
+})
