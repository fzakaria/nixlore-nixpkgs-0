From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brief: init at 0.6.0
Date: Wed, 22 Apr 2026 19:39:03 +0000
Message-ID: <512496.patch.774db8da01df@nixpkgs.nixlore.dev>
In-Reply-To: <512496@nixpkgs.nixlore.dev>
References: <512496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512496/commits/774db8da01df516a4af631dc94b450bf493e0e8d
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brief/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/br/brief/package.nix

diff --git a/pkgs/by-name/br/brief/package.nix b/pkgs/by-name/br/brief/package.nix
new file mode 100644
index 000000000000..03415d83017b
--- /dev/null
+++ b/pkgs/by-name/br/brief/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "brief";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "git-pkgs";
+    repo = "brief";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hmDtvHG51vK8s12Bh6hYkfEyLDauRUEEAIvE8n5XHuM=";
+  };
+  vendorHash = "sha256-9pxFAnvENcf1YJGrwrjO6ykknzCxXlc6P2UMsWxTjCA=";
+
+  ldflags = [
+    "-X github.com/git-pkgs/brief.Version=${finalAttrs.version}"
+  ];
+
+  __structuredAttrs = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool that detects a software project's toolchain, configuration, and conventions";
+    homepage = "https://github.com/git-pkgs/brief";
+    changelog = "https://github.com/git-pkgs/brief/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ junestepp ];
+    mainProgram = "brief";
+  };
+})
