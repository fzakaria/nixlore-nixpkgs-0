From: "Eugene Kovshilovsky" <4632199+ekovshilovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] op-forward: init at 1.0.2
Date: Sat, 17 Oct 2026 00:04:02 +0000
Message-ID: <575047.patch.30cf443859c6@nixpkgs.nixlore.dev>
In-Reply-To: <575047@nixpkgs.nixlore.dev>
References: <575047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575047/commits/30cf443859c6dd6b6050ae3d14629665bbabbe5c
X-GitHub-Login: ekovshilovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/op-forward/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/op/op-forward/package.nix

diff --git a/pkgs/by-name/op/op-forward/package.nix b/pkgs/by-name/op/op-forward/package.nix
new file mode 100644
index 000000000000..287f3f04441a
--- /dev/null
+++ b/pkgs/by-name/op/op-forward/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "op-forward";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "ekovshilovsky";
+    repo = "op-forward";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cWkX3DjSgOdZcGEI3P3ucBiFOUi+VmTGFia6ofwdMGw=";
+  };
+
+  vendorHash = "sha256-JjXY4EargMoCMtmcUHyQwFRnMMyBUoZTm0ROgnwJ8wg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ekovshilovsky/op-forward/cmd.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Forward 1Password CLI commands across SSH boundaries with biometric authentication";
+    homepage = "https://github.com/ekovshilovsky/op-forward";
+    changelog = "https://github.com/ekovshilovsky/op-forward/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ekovshilovsky ];
+    mainProgram = "op-forward";
+    platforms = lib.platforms.unix;
+  };
+})
