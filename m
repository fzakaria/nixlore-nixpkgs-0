From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-packet-multiplexer: init at 4.0.0
Date: Fri, 20 Mar 2026 11:05:12 +0000
Message-ID: <501590.patch.8289f337e319@nixpkgs.nixlore.dev>
In-Reply-To: <501590@nixpkgs.nixlore.dev>
References: <501590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501590/commits/8289f337e319da514859555ea658ef6c165ad4ba
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../chirpstack-packet-multiplexer/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix

diff --git a/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix b/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
new file mode 100644
index 000000000000..a568e22de12c
--- /dev/null
+++ b/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "chirpstack-packet-multiplexer";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "chirpstack";
+    repo = "chirpstack-packet-multiplexer";
+    tag = "v${version}";
+    hash = "sha256-BMlfYYt3fS3bOZulLqT9QRIZS0T4r/u9Y2VnQdI0oF0=";
+  };
+
+  cargoHash = "sha256-8HyIrViGKVldlA66k1fz+iHJ+ZdsGi1AqGQtxo8WLFQ=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "orward Semtech packet-forwarder data to multiple servers";
+    homepage = "https://www.chirpstack.io/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.stv0g ];
+    mainProgram = "chirpstack-packet-multiplexer";
+  };
+}
