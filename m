From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-watchdoc: init at 0.3.9
Date: Sat, 24 Jan 2026 11:51:39 +0000
Message-ID: <483340.patch.f16b813a77ff@nixpkgs.nixlore.dev>
In-Reply-To: <483340@nixpkgs.nixlore.dev>
References: <483340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483340/commits/f16b813a77ffec83fcd0de3aeb6a310a60670311
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ca/cargo-watchdoc/package.nix | 38 ++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-watchdoc/package.nix

diff --git a/pkgs/by-name/ca/cargo-watchdoc/package.nix b/pkgs/by-name/ca/cargo-watchdoc/package.nix
new file mode 100644
index 000000000000..91680f852853
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-watchdoc/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-watchdoc";
+  version = "0.3.9";
+
+  src = fetchFromGitHub {
+    owner = "romnn";
+    repo = "cargo-watchdoc";
+    rev = "v${version}";
+    sha256 = "sha256-7GBGqEWSy4ncR4o+IdUVXireg+ju6AUBSDyqmKcYUaI=";
+  };
+
+  cargoHash = "sha256-P5RlnZyzVcKYgD2TZRgUdafssJRj4ueYA+iLEltV8O0=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Generate and serve your crates documentation with hot-reloading during development";
+    mainProgram = "cargo-watchdoc";
+    homepage = "https://github.com/romnn/cargo-watchdoc";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+  };
+}
