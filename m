From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonar: init at v0.3.0
Date: Sun, 10 May 2026 19:29:52 +0000
Message-ID: <518813.patch.f783cf8de620@nixpkgs.nixlore.dev>
In-Reply-To: <518813@nixpkgs.nixlore.dev>
References: <518813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518813/commits/f783cf8de6203eda3512fefd92f39a92be6d8e83
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: PAEPCKE, Michael <git@paepcke.de>
---
 pkgs/by-name/so/sonar/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/so/sonar/package.nix

diff --git a/pkgs/by-name/so/sonar/package.nix b/pkgs/by-name/so/sonar/package.nix
new file mode 100644
index 000000000000..1b61013c2f1a
--- /dev/null
+++ b/pkgs/by-name/so/sonar/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "sonar";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "raskrebs";
+    repo = "sonar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ucOIFws3fo94o5ziJDn8ldgWkpAuiUqW8A+MQdPNy3c=";
+  };
+
+  vendorHash = "sha256-komX1AmHt2NoF1x6xsNa2RFkfVzOXfYEMPhT0zwMxjw=";
+
+  ldflags = [
+    "-s -w -X github.com/raskrebs/sonar/internal/selfupdate.Version=v${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "CLI tool for inspecting and managing services listening on localhost ports";
+    homepage = "https://github.com/raskrebs/sonar";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ paepcke ];
+    mainProgram = "sonar";
+  };
+})
