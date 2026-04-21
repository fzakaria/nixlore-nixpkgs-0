From: "apetrovic" <petrovicante6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rapina-cli: init at 0.11.0
Date: Tue, 21 Apr 2026 15:04:16 +0000
Message-ID: <512111.patch.21ceb12152c1@nixpkgs.nixlore.dev>
In-Reply-To: <512111@nixpkgs.nixlore.dev>
References: <512111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512111/commits/21ceb12152c19bf16fee36a636f1baa7615d6ac6
X-GitHub-Login: apetrovic6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapina-cli/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ra/rapina-cli/package.nix

diff --git a/pkgs/by-name/ra/rapina-cli/package.nix b/pkgs/by-name/ra/rapina-cli/package.nix
new file mode 100644
index 000000000000..22bbf8af6d17
--- /dev/null
+++ b/pkgs/by-name/ra/rapina-cli/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rapina-cli";
+  version = "0.11.0";
+
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-zdhyXJUSg8wU65YMXZBqDIkkGTh9DjSbc7b63pU2nuo=";
+  };
+
+  cargoHash = "sha256-wcYGBXs08I3E1/7Obx9E3BXmU5nFV0NBfWoALxHa4SI=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Rapina CLI is a command-line tool designed to streamline the process of generating and managing Rapina projects";
+    homepage = "https://userapina.com";
+    changelog = "https://github.com/rapina-rs/rapina/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ apetrovic ];
+    mainProgram = "rapina";
+  };
+})
