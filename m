From: "Willi Carlsen" <carlsenwilli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clusterawsadm: init at 2.13.0
Date: Thu, 13 Aug 2026 06:51:53 +0000
Message-ID: <552143.patch.f00094e1e6f5@nixpkgs.nixlore.dev>
In-Reply-To: <552143@nixpkgs.nixlore.dev>
References: <552143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552143/commits/f00094e1e6f5129058a76b61ef358b32c375aea7
X-GitHub-Login: wcarlsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Willi Carlsen <carlsenwilli@gmail.com>
---
 pkgs/by-name/cl/clusterawsadm/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/cl/clusterawsadm/package.nix

diff --git a/pkgs/by-name/cl/clusterawsadm/package.nix b/pkgs/by-name/cl/clusterawsadm/package.nix
new file mode 100644
index 000000000000..81eea5879289
--- /dev/null
+++ b/pkgs/by-name/cl/clusterawsadm/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "clusterawsadm";
+  version = "2.13.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kubernetes-sigs";
+    repo = "cluster-api-provider-aws";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-tPVYFKVZ5zyCJWOx8XSULSog61tkfi1Hbvg8Ry1dtEo=";
+  };
+
+  vendorHash = "sha256-rJ9Le4v4Q4Z6yBYfcVUZl3OqIeIkR/9pjzvp/jyAIF8=";
+
+  ldflags = [
+    "-s -w"
+    "-X 'sigs.k8s.io/cluster-api-provider-aws/v2/version.gitMajor=${lib.versions.major finalAttrs.version}'"
+    "-X 'sigs.k8s.io/cluster-api-provider-aws/v2/version.gitMinor=${lib.versions.minor finalAttrs.version}'"
+    "-X 'sigs.k8s.io/cluster-api-provider-aws/v2/version.gitVersion=${finalAttrs.version}'"
+  ];
+
+  subPackages = [ "cmd/clusterawsadm" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "CLI tool for managing AWS clusters with Cluster API";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/kubernetes-sigs/cluster-api-provider-aws";
+    changelog = "https://github.com/kubernetes-sigs/cluster-api-provider-aws/releases/tag/v${finalAttrs.version}";
+    mainProgram = "clusterawsadm";
+    maintainers = with lib.maintainers; [ wcarlsen ];
+  };
+})
