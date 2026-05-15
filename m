From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shellshot: init at 0.6.2
Date: Fri, 15 May 2026 08:42:15 +0000
Message-ID: <520363.patch.a98156c48a42@nixpkgs.nixlore.dev>
In-Reply-To: <520363@nixpkgs.nixlore.dev>
References: <520363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520363/commits/a98156c48a42df11770d5c949211edf417bac1b0
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shellshot/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/sh/shellshot/package.nix

diff --git a/pkgs/by-name/sh/shellshot/package.nix b/pkgs/by-name/sh/shellshot/package.nix
new file mode 100644
index 000000000000..f84e80e90667
--- /dev/null
+++ b/pkgs/by-name/sh/shellshot/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shellshot";
+  version = "0.6.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lhenry-dev";
+    repo = "shellshot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eBwdCP3Bu2puB9pz+a+MR8nDeQTYQoTvdq2hHsaQX0I=";
+  };
+
+  cargoHash = "sha256-a6DPo/1Q+LtgKwxP2FgcVyHcPrNLV61q58SCMKNGBUw=";
+
+  checkFlags = [
+    # Tries to make a HTTPS request that fails due to purposely missing CA trust-store in build sandbox
+    "--skip=theme::tests::test_load_from_url_valid"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Transform your command-line output into clean, shareable images with a single command";
+    homepage = "https://github.com/lhenry-dev/shellshot";
+    changelog = "https://github.com/lhenry-dev/shellshot/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "shellshot";
+  };
+})
