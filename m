From: "Daniel Baker" <dan@djacu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbtree: init at 0.1.0
Date: Fri, 31 Jul 2026 17:21:53 +0000
Message-ID: <547836.patch.65123d9625d5@nixpkgs.nixlore.dev>
In-Reply-To: <547836@nixpkgs.nixlore.dev>
References: <547836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547836/commits/65123d9625d51cc0c2d2d2c539dbabd7cebd5cb3
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbtree/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/us/usbtree/package.nix

diff --git a/pkgs/by-name/us/usbtree/package.nix b/pkgs/by-name/us/usbtree/package.nix
new file mode 100644
index 000000000000..062072ce8d4a
--- /dev/null
+++ b/pkgs/by-name/us/usbtree/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "usbtree";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gnomeria";
+    repo = "usbtree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-52Ppiv2bYLJR4/h0gyxfBtRnyCQkfNBmCNyr5hWe3uY=";
+  };
+
+  cargoHash = "sha256-ux1S/0pu7at3UyYiWLpCsrxtd/Hoqf8l9Egp4HIHogY=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Live USB device tree in your terminal. Rust TUI, no root, no libusb. Full activity metrics on Linux; device tree on macOS/Windows";
+    homepage = "https://github.com/gnomeria/usbtree";
+    changelog = "https://github.com/gnomeria/usbtree/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.djacu
+    ];
+    mainProgram = "usbtree";
+  };
+})
