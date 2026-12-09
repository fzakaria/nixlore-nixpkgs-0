From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] milvus-backup: init at 0.6.3
Date: Wed, 09 Dec 2026 16:15:47 +0000
Message-ID: <599900.patch.428e3908e478@nixpkgs.nixlore.dev>
In-Reply-To: <599900@nixpkgs.nixlore.dev>
References: <599900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599900/commits/428e3908e4788fac395c12ff2351eba2d052e680
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/milvus-backup/package.nix | 50 +++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/mi/milvus-backup/package.nix

diff --git a/pkgs/by-name/mi/milvus-backup/package.nix b/pkgs/by-name/mi/milvus-backup/package.nix
new file mode 100644
index 000000000000..e475b7949942
--- /dev/null
+++ b/pkgs/by-name/mi/milvus-backup/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "milvus-backup";
+  version = "0.6.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "zilliztech";
+    repo = "milvus-backup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BbdlGBvFYGXP6YDALWzPQkJCGxolkvdrx2fqn0Vk6Q0=";
+  };
+
+  vendorHash = "sha256-9JpCkIvJsSYOtuW+Uu4v6wHyRUS0rBYy5kTRJUi4Hp0=";
+
+  excludedPackages = [
+    "cmd/etcd-schema-verify"
+    "cmd/inittarget"
+  ];
+
+  ldflags = [
+    "-X github.com/zilliztech/milvus-backup/version.Version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--help";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Backup and restore tool for Milvus";
+    homepage = "https://github.com/zilliztech/milvus-backup";
+    changelog = "https://github.com/zilliztech/milvus-backup/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+    mainProgram = "milvus-backup";
+  };
+})
