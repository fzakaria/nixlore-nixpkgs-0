From: "kayskayskays" <kays6061@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cocoa-archive: init at 0.1.0
Date: Sat, 13 Jun 2026 15:01:37 +0000
Message-ID: <531392.patch.ca256ddcb8ff@nixpkgs.nixlore.dev>
In-Reply-To: <531392@nixpkgs.nixlore.dev>
References: <531392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531392/commits/ca256ddcb8ffb28de89b6f947cd6c1789f64d7eb
X-GitHub-Login: kayskayskays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocoa-archive/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/co/cocoa-archive/package.nix

diff --git a/pkgs/by-name/co/cocoa-archive/package.nix b/pkgs/by-name/co/cocoa-archive/package.nix
new file mode 100644
index 000000000000..f0b111ba3776
--- /dev/null
+++ b/pkgs/by-name/co/cocoa-archive/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  runCommand,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cocoa-archive";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-4QoGeW3Pk1NNZtD1o00xzp2RZBFiaX+iLW2PhPa6SL4=";
+  };
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  cargoHash = "sha256-gDEMQQJn/bgHpviI38BjYqu/r0SRwh9K1m4cC0pQusM=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Generate property list archives for supported macOS Cocoa objects";
+    homepage = "https://github.com/kayskayskays/cocoa-archive";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kayskayskays ];
+    mainProgram = "cocoa-archive";
+  };
+})
