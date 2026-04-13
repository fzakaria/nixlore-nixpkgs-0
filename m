From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbom-tools: init at 0.1.19
Date: Mon, 13 Apr 2026 21:00:23 +0000
Message-ID: <509734.patch.7e6ef75501ad@nixpkgs.nixlore.dev>
In-Reply-To: <509734@nixpkgs.nixlore.dev>
References: <509734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509734/commits/7e6ef75501ad2f0d9dec407661ce2bbca6522c0a
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbom-tools/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbom-tools/package.nix

diff --git a/pkgs/by-name/sb/sbom-tools/package.nix b/pkgs/by-name/sb/sbom-tools/package.nix
new file mode 100644
index 000000000000..3bafa7243054
--- /dev/null
+++ b/pkgs/by-name/sb/sbom-tools/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sbom-tools";
+  version = "0.1.19";
+
+  src = fetchFromGitHub {
+    owner = "sbom-tool";
+    repo = "sbom-tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-av2MC/CDOLdRLMz6WgO2RC7Pg4oBj8kRQCLRsAGsPqs=";
+  };
+
+  cargoHash = "sha256-lcigSHA4AvuE/vnpjOl6E3Nhux1vluGuniucL3VQCm8=";
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion \
+      --cmd sbom-tools \
+      --bash <($out/bin/sbom-tools completions bash) \
+      --fish <($out/bin/sbom-tools completions fish) \
+      --zsh <($out/bin/sbom-tools completions zsh)
+
+    $out/bin/sbom-tools man > ./sbom-tools.1
+    installManPage ./sbom-tools.1
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Semantic SBOM/CBOM diff, quality scoring, and TUI analysis tool for CycloneDX/SPDX formats";
+    downloadPage = "https://github.com/sbom-tool/sbom-tools";
+    homepage = "https://sbom.tools/";
+    changelog = "https://github.com/sbom-tool/sbom-tools/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "sbom-tools";
+  };
+})
