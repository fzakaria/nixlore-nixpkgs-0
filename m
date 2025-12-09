From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt-atlantis-config: init at 1.21.1
Date: Tue, 09 Dec 2025 08:19:05 +0000
Message-ID: <469229.patch.83ffe6a48aa1@nixpkgs.nixlore.dev>
In-Reply-To: <469229@nixpkgs.nixlore.dev>
References: <469229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469229/commits/83ffe6a48aa1d82abffb0edc4f71ea170b3970ed
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/terragrunt-atlantis-config/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/te/terragrunt-atlantis-config/package.nix

diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
new file mode 100644
index 000000000000..2a6d6ae5e7c0
--- /dev/null
+++ b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "terragrunt-atlantis-config";
+  version = "1.21.1";
+
+  src = fetchFromGitHub {
+    owner = "transcend-io";
+    repo = "terragrunt-atlantis-config";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lh5c5+Lj2jb9BrM3piG9ERUjluiN0f/sPYp4OyKzYBw=";
+  };
+
+  vendorHash = "sha256-brTFOsO2tgWlli1z0W0DGh7114iSlTMHlSZWoFmGdAs=";
+
+  env.CGO_ENABLED = 0;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  doCheck = false; # requires network access
+
+  ldflags = [
+    "-X main.VERSION=${finalAttrs.version}"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/transcend-io/terragrunt-atlantis-config";
+    changelog = "https://github.com/transcend-io/terragrunt-atlantis-config/releases/tag/v${finalAttrs.version}";
+    description = "Generate Atlantis Config for Terragrunt projects";
+    mainProgram = "terragrunt-atlantis-config";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      yethal
+    ];
+  };
+})
