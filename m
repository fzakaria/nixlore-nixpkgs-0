From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpawolf: init at 1.2.0
Date: Mon, 31 Aug 2026 09:12:08 +0000
Message-ID: <558308.patch.6cc5d7c01467@nixpkgs.nixlore.dev>
In-Reply-To: <558308@nixpkgs.nixlore.dev>
References: <558308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558308/commits/6cc5d7c01467bfd3cda04adaf8620b4775ba3c26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WPA/WPA2/WPA3 PSK handshake extractor for hashcat modes 22000
and 37100

https://github.com/StrongWind1/WPAWolf
---
 pkgs/by-name/wp/wpawolf/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/wp/wpawolf/package.nix

diff --git a/pkgs/by-name/wp/wpawolf/package.nix b/pkgs/by-name/wp/wpawolf/package.nix
new file mode 100644
index 000000000000..a4acbd983853
--- /dev/null
+++ b/pkgs/by-name/wp/wpawolf/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wpawolf";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "StrongWind1";
+    repo = "WPAWolf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uIwqUjrQyXKigOlZEpdz79dLMDSLBPywAlEI+EPtY7Q=";
+  };
+
+  cargoHash = "sha256-RurWRGy5K1Y/XjdSLLkUEbOZhYdYf7MgEcQJGT07FXk=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "WPA/WPA2/WPA3 PSK handshake extractor for hashcat modes 22000 and 37100";
+    homepage = "https://github.com/StrongWind1/WPAWolf";
+    changelog = "https://github.com/StrongWind1/WPAWolf/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "wpawolf";
+  };
+})
