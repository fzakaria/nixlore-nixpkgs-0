From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rs-reticulum: init at 0.9.4
Date: Sun, 07 Jun 2026 17:33:38 +0000
Message-ID: <529207.patch.20a60dd04c0b@nixpkgs.nixlore.dev>
In-Reply-To: <529207@nixpkgs.nixlore.dev>
References: <529207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529207/commits/20a60dd04c0bbbfb1a823490dc7bb052c230e533
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rs-reticulum/package.nix | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/rs/rs-reticulum/package.nix

diff --git a/pkgs/by-name/rs/rs-reticulum/package.nix b/pkgs/by-name/rs/rs-reticulum/package.nix
new file mode 100644
index 000000000000..5d4ec797437e
--- /dev/null
+++ b/pkgs/by-name/rs/rs-reticulum/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  bzip2,
+  dbus,
+  python3,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rs-reticulum";
+  version = "0.9.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ratspeak";
+    repo = "rsReticulum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9+Xn3fXcH+iTKh+SRh2CHLoK5N9Aqmk5cSXLQEmUYB0=";
+  };
+
+  cargoHash = "sha256-uBYYK8RQ2+D51xUM51TY9K7WbYiw5oNaNouKn610YH0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    bzip2
+    dbus
+  ];
+
+  nativeCheckInputs = [
+    python3
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rust implementation of the Reticulum networking stack";
+    homepage = "https://github.com/ratspeak/rsReticulum";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "rs-reticulum";
+  };
+})
