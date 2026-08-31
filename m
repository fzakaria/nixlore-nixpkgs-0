From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wepwolf: init at 1.2.0
Date: Mon, 31 Aug 2026 09:29:50 +0000
Message-ID: <558311.patch.e5efa3930349@nixpkgs.nixlore.dev>
In-Reply-To: <558311@nixpkgs.nixlore.dev>
References: <558311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558311/commits/e5efa3930349e92ceb285a1f7b0187a92a4c36be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for offline, passive WEP key recovery from 802.11 captures

https://github.com/StrongWind1/WEPWolf
---
 pkgs/by-name/we/wepwolf/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/we/wepwolf/package.nix

diff --git a/pkgs/by-name/we/wepwolf/package.nix b/pkgs/by-name/we/wepwolf/package.nix
new file mode 100644
index 000000000000..fc79baab565d
--- /dev/null
+++ b/pkgs/by-name/we/wepwolf/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wepwolf";
+  version = "1.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "StrongWind1";
+    repo = "WEPWolf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZjhI9pmanBMkOIVHHLhC40sBqLyu24RAuBqLGjJDksM=";
+  };
+
+  cargoHash = "sha256-Rv8A5X644BgM0v/RwreHPTxZpQo+rvsny6vvO23cDRY=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = false;
+
+  pythonImportsCheck = [ "wepwolf_docs" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for offline, passive WEP key recovery from 802.11 captures";
+    homepage = "https://github.com/StrongWind1/WEPWolf";
+    changelog = "https://github.com/StrongWind1/WEPWolf/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "wepwolf";
+  };
+})
