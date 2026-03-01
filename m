From: "Willi Carlsen" <carlsenwilli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ec2-spot-interrupter: init at 0.0.16
Date: Sun, 01 Mar 2026 18:53:16 +0000
Message-ID: <495580.patch.635a0c628a50@nixpkgs.nixlore.dev>
In-Reply-To: <495580@nixpkgs.nixlore.dev>
References: <495580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495580/commits/635a0c628a50e625b78e1edec885cd44ef336bcd
X-GitHub-Login: wcarlsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Willi Carlsen <carlsenwilli@gmail.com>
---
 .../ec/ec2-spot-interrupter/package.nix       | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ec/ec2-spot-interrupter/package.nix

diff --git a/pkgs/by-name/ec/ec2-spot-interrupter/package.nix b/pkgs/by-name/ec/ec2-spot-interrupter/package.nix
new file mode 100644
index 000000000000..d670307b958e
--- /dev/null
+++ b/pkgs/by-name/ec/ec2-spot-interrupter/package.nix
@@ -0,0 +1,48 @@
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
+    hash = "sha256-AdU+RzK1PBLNjKDQkysQQIRv8w8BLvgzN3zq4spo+6o=";
+  };
+
+  vendorHash = "sha256-pjNElAW9Qno7TesLVD4GYGKL++qCZY0pnRJcbZ1aEYg=";
+
+  subPackages = [ "cmd" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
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
