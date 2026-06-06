From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domain-check: init at 1.0.2
Date: Sat, 06 Jun 2026 09:52:16 +0000
Message-ID: <528745.patch.3019e3420b27@nixpkgs.nixlore.dev>
In-Reply-To: <528745@nixpkgs.nixlore.dev>
References: <528745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528745/commits/3019e3420b276ac969f3868a9e21437e16ba861d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to check domain availability

https://github.com/saidutt46/domain-check
---
 pkgs/by-name/do/domain-check/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/do/domain-check/package.nix

diff --git a/pkgs/by-name/do/domain-check/package.nix b/pkgs/by-name/do/domain-check/package.nix
new file mode 100644
index 000000000000..bc375829d78e
--- /dev/null
+++ b/pkgs/by-name/do/domain-check/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "domain-check";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "saidutt46";
+    repo = "domain-check";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+gNuwJ0ohpAqpKygwIjBLpOIrW9QFFdyRo3mAFDbGJs=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-txgOQvoQ6ADD5VqxUrJ1yr4ycje6b6FCOxIMg3he8Gw=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkFlags = [
+    # CLI tests
+    "--skip=test_all_with_bootstrap_returns_more_than_32_tlds"
+    "--skip=test_backward_compat_no_generation_flags"
+    "--skip=test_config_detailed_info_respected_without_flag"
+    "--skip=test_custom_preset_from_config"
+    "--skip=test_env_detailed_info_respected_without_flag"
+    # Tests require network access
+    "--skip=test_known_taken_domain_google_com"
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Tool to check domain availability";
+    homepage = "https://github.com/saidutt46/domain-check";
+    changelog = "https://github.com/saidutt46/domain-check/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "domain-check";
+  };
+})
