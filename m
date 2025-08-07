From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aegis-rs: init at 0.4.0
Date: Thu, 07 Aug 2025 10:50:25 +0000
Message-ID: <431714.patch.7ba7edad0309@nixpkgs.nixlore.dev>
In-Reply-To: <431714@nixpkgs.nixlore.dev>
References: <431714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431714/commits/7ba7edad03092e239b0f5a54ab6eade22c2136e4
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aegis-rs/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ae/aegis-rs/package.nix

diff --git a/pkgs/by-name/ae/aegis-rs/package.nix b/pkgs/by-name/ae/aegis-rs/package.nix
new file mode 100644
index 000000000000..1432f4edd3bd
--- /dev/null
+++ b/pkgs/by-name/ae/aegis-rs/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "aegis-rs";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "Granddave";
+    repo = "aegis-rs";
+    rev = "v${version}";
+    hash = "sha256-QqOZybggHD2+W51+4r1rp2YA4oyJnXsuXdYJCbkOpHo=";
+  };
+
+  cargoHash = "sha256-9V4bBgEeuhz008Su4Z1WEVY4CpIbk8BuyRD2vIxtcWY=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  meta = {
+    description = "CLI tool for generating OTP codes from Aegis Authenticator vault backups";
+    homepage = "https://github.com/Granddave/aegis-rs";
+    changelog = "https://github.com/Granddave/aegis-rs/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tennox ];
+    mainProgram = "aegis-rs";
+    platforms = lib.platforms.all;
+  };
+}
\ No newline at end of file
