From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weave: init at 0.3.6
Date: Mon, 20 Jul 2026 01:34:22 +0000
Message-ID: <543667.patch.f4229491c3bc@nixpkgs.nixlore.dev>
In-Reply-To: <543667@nixpkgs.nixlore.dev>
References: <543667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543667/commits/f4229491c3bc50d0b6135fac05f92478cea00d46
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weave/package.nix | 69 +++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/we/weave/package.nix

diff --git a/pkgs/by-name/we/weave/package.nix b/pkgs/by-name/we/weave/package.nix
new file mode 100644
index 000000000000..1f38eab1cfc0
--- /dev/null
+++ b/pkgs/by-name/we/weave/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "weave";
+  version = "0.3.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ataraxy-labs";
+    repo = "weave";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VlJUXAXlWpFGlJgAEhhdeX35AZV/G/IJlXEjU/7SfJg=";
+  };
+
+  cargoHash = "sha256-ZPe9l3S88idwYrayT5mmagW/VdA0VlUHTDXVyHoOF1w=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "weave"
+
+    "--bin"
+    "weave-driver"
+
+    "--bin"
+    "weave-mcp"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "weave-cli"
+
+    "--package"
+    "weave-driver"
+
+    "--package"
+    "weave-mcp"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Entity-level semantic merge driver for Git";
+    homepage = "https://ataraxy-labs.github.io/weave/";
+    changelog = "https://github.com/ataraxy-labs/weave/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [ malix ];
+    mainProgram = "weave";
+  };
+})
