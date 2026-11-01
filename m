From: "a2not" <31874975+a2not@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sops-sakura-kms: init at 0.7.0
Date: Sun, 01 Nov 2026 09:10:50 +0000
Message-ID: <581685.patch.7b2c806aa07d@nixpkgs.nixlore.dev>
In-Reply-To: <581685@nixpkgs.nixlore.dev>
References: <581685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581685/commits/7b2c806aa07d9d72d2752e9be43a0dff8ffb6f68
X-GitHub-Login: a2not
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sops-sakura-kms/package.nix | 60 +++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/so/sops-sakura-kms/package.nix

diff --git a/pkgs/by-name/so/sops-sakura-kms/package.nix b/pkgs/by-name/so/sops-sakura-kms/package.nix
new file mode 100644
index 000000000000..de7bb40b7573
--- /dev/null
+++ b/pkgs/by-name/so/sops-sakura-kms/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  sops,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sops-sakura-kms";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "fujiwara";
+    repo = "sops-sakura-kms";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-81i8VsZOlEd77b0VZ7B1EoSjzArw7Gp4v3yQQeXNwd0=";
+  };
+
+  subPackages = [
+    "cmd/sops-sakura-kms"
+  ];
+
+  vendorHash = "sha256-tK3P2q+3vxV+XEda/HQFz8fs6J0OfVW4ik/nGgsWnlE=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/sops-sakura-kms \
+      --prefix PATH : ${lib.makeBinPath [ sops ]}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SOPS wrapper that uses Sakura Cloud KMS";
+    homepage = "https://github.com/fujiwara/sops-sakura-kms";
+    changelog = "https://github.com/fujiwara/sops-sakura-kms/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ a2not ];
+    mainProgram = "sops-sakura-kms";
+  };
+})
