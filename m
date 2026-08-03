From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syntaqlite: init at 0.7.1
Date: Mon, 03 Aug 2026 10:07:40 +0000
Message-ID: <548745.patch.91e0f1061699@nixpkgs.nixlore.dev>
In-Reply-To: <548745@nixpkgs.nixlore.dev>
References: <548745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548745/commits/91e0f10616998433aef8493a6584764839a61acc
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syntaqlite/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/sy/syntaqlite/package.nix

diff --git a/pkgs/by-name/sy/syntaqlite/package.nix b/pkgs/by-name/sy/syntaqlite/package.nix
new file mode 100644
index 000000000000..b71ffbdb9078
--- /dev/null
+++ b/pkgs/by-name/sy/syntaqlite/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "syntaqlite";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "LalitMaganti";
+    repo = "syntaqlite";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-v+QRu8fgafryp4jN9lAxZybe6r1MKRxn0xolx9GYKXA=";
+  };
+
+  cargoHash = "sha256-BldZR7ElAwp1OVk0D22Y/+vyFz+eR/+EoGihqHLzEOg=";
+
+  cargoBuildFlags = [
+    "--package"
+    "syntaqlite-cli"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "syntaqlite-cli"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Fast, accurate SQLite SQL formatter, validator, and language server — built on SQLite's own grammar";
+    homepage = "https://syntaqlite.com";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ambroisie ];
+    mainProgram = "syntaqlite";
+  };
+})
