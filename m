From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt-atlantis-config: init at 1.21.1
Date: Tue, 01 Sep 2026 18:09:57 +0000
Message-ID: <558871.patch.1927f3df2052@nixpkgs.nixlore.dev>
In-Reply-To: <558871@nixpkgs.nixlore.dev>
References: <558871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558871/commits/1927f3df205297d38cbf447c24ee6894a8aa3a01
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/terragrunt-atlantis-config/package.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/te/terragrunt-atlantis-config/package.nix

diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
new file mode 100644
index 000000000000..7a4e7356b6f3
--- /dev/null
+++ b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "terragrunt-atlantis-config";
+  version = "1.21.1";
+
+  __structuredAttrs = true;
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
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  preCheck = ''
+    mkdir -p cmd/test_artifacts
+  '';
+
+  meta = {
+    changelog = "https://github.com/transcend-io/terragrunt-atlantis-config/releases/tag/v${finalAttrs.version}";
+    description = "Generate Atlantis config for Terragrunt projects";
+    homepage = "https://github.com/transcend-io/terragrunt-atlantis-config";
+    license = lib.licenses.mit;
+    mainProgram = "terragrunt-atlantis-config";
+    maintainers = with lib.maintainers; [ benley ];
+  };
+})
