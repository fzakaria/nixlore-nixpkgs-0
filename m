From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feishu-cli: init at 1.7.0
Date: Wed, 04 Mar 2026 02:28:07 +0000
Message-ID: <496453.patch.8c3c75c8888b@nixpkgs.nixlore.dev>
In-Reply-To: <496453@nixpkgs.nixlore.dev>
References: <496453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496453/commits/8c3c75c8888b0ba9173618c1273116e363cb076a
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feishu-cli/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/fe/feishu-cli/package.nix

diff --git a/pkgs/by-name/fe/feishu-cli/package.nix b/pkgs/by-name/fe/feishu-cli/package.nix
new file mode 100644
index 000000000000..74029ceb7087
--- /dev/null
+++ b/pkgs/by-name/fe/feishu-cli/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "feishu-cli";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "riba2534";
+    repo = "feishu-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MO9RpMEJcWIrOoJ+O4IpF7wmnhYNNYpLJC/2IhkrQeg=";
+  };
+
+  vendorHash = "sha256-j2X9sPUYLqOdHzXJCXP2s4uL6rerjZboEwKHofIE1sE=";
+
+  subPackages = [ "." ];
+
+  ldflags = [ "-X main.Version=${finalAttrs.src.tag}" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for Feishu (Lark) Open Platform";
+    homepage = "https://github.com/riba2534/feishu-cli";
+    changelog = "https://github.com/riba2534/feishu-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chillcicada ];
+    mainProgram = "feishu-cli";
+  };
+})
