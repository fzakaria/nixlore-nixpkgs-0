From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrotpm-tools: init at 1.1.0
Date: Sun, 28 Dec 2025 14:33:22 +0000
Message-ID: <474812.patch.388b6940a32d@nixpkgs.nixlore.dev>
In-Reply-To: <474812@nixpkgs.nixlore.dev>
References: <474812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474812/commits/388b6940a32dc95c8dbc0b5d26ccf0d3c36b9452
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used for building NixOS EC2 Attestable AMIs [0]

Currently the packaging for that lives in a separate AWS repo
but I want the tooling to be in nixpkgs instead ideally.

[0] - https://github.com/aws/nitrotpm-attestation-samples/tree/main/nix
---
 pkgs/by-name/ni/nitrotpm-tools/package.nix | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ni/nitrotpm-tools/package.nix

diff --git a/pkgs/by-name/ni/nitrotpm-tools/package.nix b/pkgs/by-name/ni/nitrotpm-tools/package.nix
new file mode 100644
index 000000000000..2ac90fe24fd0
--- /dev/null
+++ b/pkgs/by-name/ni/nitrotpm-tools/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  tpm2-tss,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nitrotpm-tools";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "NitroTPM-Tools";
+    rev = "v${version}";
+    hash = "sha256-ZTASHHa+LQ/hNaM0qfsaGdNwkZQQZnR9+f05DHbviLw=";
+  };
+
+  cargoHash = "sha256-z0b0bLKrnLdMfGKp9aIg3DPW3MJnEhjy9GjCYy44TTQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    tpm2-tss
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Collection of utilities for working with NitroTPM attestation";
+    longDescription = ''
+      A collection of utilities for working with NitroTPM attestation on AWS EC2.
+      Includes nitro-tpm-attest for requesting attestation documents and
+      nitro-tpm-pcr-compute for precomputing PCR values of UKIs (Unified Kernel Images).
+    '';
+    homepage = "https://github.com/aws/NitroTPM-Tools";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ arianvp ];
+    platforms = lib.platforms.linux;
+  };
+}
