From: =?utf-8?q?=C5=BDeljko_Urban?= <zeljkourban@pvh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsdac: init at 0.22.4
Date: Wed, 21 Jan 2026 10:54:22 +0000
Message-ID: <482241.patch.19ef8d93d3c6@nixpkgs.nixlore.dev>
In-Reply-To: <482241@nixpkgs.nixlore.dev>
References: <482241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482241/commits/19ef8d93d3c663f26ca20f9fdc0d1518f0a35930
X-GitHub-Login: zelkourban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLI tool for drawing AWS infrastructure diagrams through YAML code.

https://github.com/awslabs/diagram-as-code
---
 pkgs/by-name/aw/awsdac/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/aw/awsdac/package.nix

diff --git a/pkgs/by-name/aw/awsdac/package.nix b/pkgs/by-name/aw/awsdac/package.nix
new file mode 100644
index 000000000000..9a6d08936544
--- /dev/null
+++ b/pkgs/by-name/aw/awsdac/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "awsdac";
+  version = "0.22.4";
+
+  src = fetchFromGitHub {
+    owner = "awslabs";
+    repo = "diagram-as-code";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MhIGrkP/wpO+gf1SMSaO1CQVLRxFY48XQnnN6HELUtg=";
+  };
+
+  vendorHash = "sha256-1yQnjQfOY69lTpPjI9sA9SwdeMx+iAK6QUEVqQOnprY=";
+
+  subPackages = [ "cmd/awsdac" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for drawing AWS infrastructure diagrams through YAML code";
+    homepage = "https://github.com/awslabs/diagram-as-code";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ zelkourban ];
+    mainProgram = "awsdac";
+  };
+})
