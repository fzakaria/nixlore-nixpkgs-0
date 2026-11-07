From: "Kenichiro Goto" <kenichiro3114@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rexdiff: init at 0.4.0
Date: Sat, 07 Nov 2026 07:34:23 +0000
Message-ID: <584322.patch.ec8450b6c18b@nixpkgs.nixlore.dev>
In-Reply-To: <584322@nixpkgs.nixlore.dev>
References: <584322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584322/commits/ec8450b6c18b9d997e7865cd47d659d7c00a7694
X-GitHub-Login: frinfo702
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/rexdiff/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/re/rexdiff/package.nix

diff --git a/pkgs/by-name/re/rexdiff/package.nix b/pkgs/by-name/re/rexdiff/package.nix
new file mode 100644
index 000000000000..bc387e7faf3d
--- /dev/null
+++ b/pkgs/by-name/re/rexdiff/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  git,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "rexdiff";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "frinfo702";
+    repo = "rexdiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QaWkL0TOVNIjjPAbA02n11CzmPdFRZhpP6oTFZQDrNQ=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-7bU/Nr4WwIW8RZWqEC5RnUdCGqAF3/nVB5KeumkAacM=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  nativeCheckInputs = [ git ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Diff viewer for coding agents in Rex";
+    homepage = "https://github.com/frinfo702/rexdiff";
+    changelog = "https://github.com/frinfo702/rexdiff/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frinfo702 ];
+    mainProgram = "rexdiff";
+    platforms = lib.platforms.unix;
+  };
+})
