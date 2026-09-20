From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ikebuster: init at 0.2.0
Date: Sun, 20 Sep 2026 09:52:52 +0000
Message-ID: <565187.patch.fdd15eb3f76d@nixpkgs.nixlore.dev>
In-Reply-To: <565187@nixpkgs.nixlore.dev>
References: <565187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565187/commits/fdd15eb3f76d7ba26cf87fb9d984df094a294969
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scanner for IKE

https://github.com/myOmikron/ikebuster
---
 pkgs/by-name/ik/ikebuster/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ik/ikebuster/package.nix

diff --git a/pkgs/by-name/ik/ikebuster/package.nix b/pkgs/by-name/ik/ikebuster/package.nix
new file mode 100644
index 000000000000..02863c1ebb73
--- /dev/null
+++ b/pkgs/by-name/ik/ikebuster/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  libpcap,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ikebuster";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "myOmikron";
+    repo = "ikebuster";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7+i/Zzjey555M3fv7KBNsgSapehz1OUhzrTUIWmO/qM=";
+  };
+
+  buildFeatures = [ "bin" ];
+
+  cargoHash = "sha256-hFi9CaG4xaP5bf152Be1ihubtmYLEauDkeBhoeXkkAw=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libpcap ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # Cargo.lock is outdated
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scanner for IKE";
+    homepage = "https://github.com/myOmikron/ikebuster";
+    changelog = "https://github.com/myOmikron/ikebuster/blob/${finalAttrs.src.rev}/Changelog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ikebuster";
+  };
+})
