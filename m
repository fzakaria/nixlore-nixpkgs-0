From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defmt-print: init at 1.1.0
Date: Thu, 13 Aug 2026 19:46:47 +0000
Message-ID: <552394.patch.4921036eb516@nixpkgs.nixlore.dev>
In-Reply-To: <552394@nixpkgs.nixlore.dev>
References: <552394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552394/commits/4921036eb516d36742daad23e1edbf4b27f3d8b7
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defmt-print/package.nix | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/de/defmt-print/package.nix

diff --git a/pkgs/by-name/de/defmt-print/package.nix b/pkgs/by-name/de/defmt-print/package.nix
new file mode 100644
index 000000000000..e9b311fb683a
--- /dev/null
+++ b/pkgs/by-name/de/defmt-print/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "defmt-print";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "knurling-rs";
+    repo = "defmt";
+    tag = "defmt-print-v${finalAttrs.version}";
+    hash = "sha256-owG78NHFy7A+fZnnnY1GplAXvDyc++WO9t8dAGyQP6s=";
+  };
+
+  cargoHash = "sha256-hgPX5HkVfSK4FHCnFFYuG4KdzjUrbta6LQa+8rK8TuA=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "defmt-print"
+  ];
+
+  # Fails with
+  #
+  # error: to run unit tests enable the `unstable-test` feature, e.g. `cargo t --features unstable-test`
+  doCheck = false;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Utility for decoding and printing defmt encoded logs to stdout";
+    mainProgram = "defmt-print";
+    homepage = "https://defmt.ferrous-systems.com/";
+    changelog = "https://github.com/knurling-rs/defmt/blob/main/CHANGELOG.md#defmt-print";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ rycee ];
+    platforms = lib.platforms.linux;
+  };
+})
