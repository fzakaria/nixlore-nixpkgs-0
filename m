From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n-task-runner-launcher: init at 1.4.2
Date: Fri, 06 Feb 2026 00:13:32 +0000
Message-ID: <487478.patch.21260ee713f4@nixpkgs.nixlore.dev>
In-Reply-To: <487478@nixpkgs.nixlore.dev>
References: <487478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487478/commits/21260ee713f4579f8065867347d474d213628837
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../n8/n8n-task-runner-launcher/package.nix   | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/n8/n8n-task-runner-launcher/package.nix

diff --git a/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix b/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
new file mode 100644
index 000000000000..bacc5179af62
--- /dev/null
+++ b/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "n8n-task-runner-launcher";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "n8n-io";
+    repo = "task-runner-launcher";
+    tag = finalAttrs.version;
+    hash = "sha256-kfwI3Qy0Zh4fQ+SYX9fvdDEV2Gdu4qGD3ZOb5Z10Bbc=";
+  };
+
+  vendorHash = "sha256-5dcIELsNFGB5qTmfpY/YRWeN2z9GdanysGw4Lqpfsi0=";
+
+  postInstall = ''
+    mv $out/bin/launcher $out/bin/n8n-task-runner-launcher
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Launcher for n8n task runners";
+    homepage = "https://github.com/n8n-io/task-runner-launcher";
+    changelog = "https://github.com/n8n-io/task-runner-launcher/releases/${finalAttrs.version}";
+    license = lib.licenses.sustainableUse;
+    maintainers = with lib.maintainers; [ sweenu ];
+    mainProgram = "n8n-task-runner-launcher";
+  };
+})
