From: "Willi Carlsen" <carlsenwilli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ec2-spot-interrupter: init at 0.0.16
Date: Sat, 28 Feb 2026 08:47:43 +0000
Message-ID: <495136.patch.217eee597e40@nixpkgs.nixlore.dev>
In-Reply-To: <495136@nixpkgs.nixlore.dev>
References: <495136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495136/commits/217eee597e40e8dd3a47da855242b0835e8880e7
X-GitHub-Login: wcarlsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ec/ec2-spot-interrupter/package.nix       | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ec/ec2-spot-interrupter/package.nix

diff --git a/pkgs/by-name/ec/ec2-spot-interrupter/package.nix b/pkgs/by-name/ec/ec2-spot-interrupter/package.nix
new file mode 100644
index 000000000000..c4aa7163dabc
--- /dev/null
+++ b/pkgs/by-name/ec/ec2-spot-interrupter/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ec2-spot-interrupter";
+  version = "0.0.16";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "amazon-ec2-spot-interrupter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lsd0ahIpN8l3qpXofA7Rjlg0f0J+GJtFiPAvo/wy6Mw=";
+  };
+
+  vendorHash = "sha256-qrxYLnj8DEGNtIq6sC7xvNBLgguG/lj9YLqgLFumQtE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.versionID=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    rm $out/bin/readme-test
+    mv $out/bin/cmd $out/bin/ec2-spot-interrupter
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Trigger Amazon EC2 Spot Interruption Notifications and Rebalance Recommendations";
+    homepage = "https://github.com/aws/amazon-ec2-spot-interrupter";
+    changelog = "https://github.com/aws/amazon-ec2-spot-interrupter/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wcarlsen ];
+    mainProgram = "ec2-spot-interrupter";
+  };
+})
