From: "Shakhzod Kudratov" <shakhzodkudratov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-rinf-cli: init at 8.7.2
Date: Wed, 20 Aug 2025 11:12:59 +0000
Message-ID: <435230.patch.29efad2d7d28@nixpkgs.nixlore.dev>
In-Reply-To: <435230@nixpkgs.nixlore.dev>
References: <435230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435230/commits/29efad2d7d289f2e7435ec06852dcd12b798009c
X-GitHub-Login: aeshakhzod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-rinf-cli/package.nix | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-rinf-cli/package.nix

diff --git a/pkgs/by-name/ca/cargo-rinf-cli/package.nix b/pkgs/by-name/ca/cargo-rinf-cli/package.nix
new file mode 100644
index 000000000000..fe9162cf8c86
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-rinf-cli/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-rinf-cli";
+  version = "8.7.2";
+
+  src = fetchCrate {
+    inherit (finalAttrs) version;
+    pname = "rinf_cli";
+    hash = "sha256-IUeo8B6cjJRvOomTbr9NX6JVeQrO0aRlmLaYDivUqJE=";
+  };
+
+  cargoHash = "sha256-iqTXEab38UUQuNVQmEiRNZHjLxhXk1rIA1ih9U5beHo=";
+
+  meta = {
+    description = "Rust for native business logic, Flutter for flexible and beautiful GUI";
+    mainProgram = "rinf";
+    homepage = "https://github.com/cunarist/rinf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      shakhzodkudratov
+    ];
+  };
+})
