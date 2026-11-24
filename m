From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azdo: init at 0.8.5
Date: Tue, 24 Nov 2026 04:17:00 +0000
Message-ID: <592419.patch.8334dda8bf3a@nixpkgs.nixlore.dev>
In-Reply-To: <592419@nixpkgs.nixlore.dev>
References: <592419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592419/commits/8334dda8bf3a94a36c86ba1ba44693c27f84428a
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azdo/package.nix | 47 ++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/az/azdo/package.nix

diff --git a/pkgs/by-name/az/azdo/package.nix b/pkgs/by-name/az/azdo/package.nix
new file mode 100644
index 000000000000..3ecee6b91094
--- /dev/null
+++ b/pkgs/by-name/az/azdo/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "azdo";
+  version = "0.8.5";
+
+  src = fetchFromGitHub {
+    owner = "elpulgo";
+    repo = "azdo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TtlZ7JkFCGKpj6p+Pv/w4buE6YdKFFWfWrquhDRUjsE=";
+  };
+
+  vendorHash = "sha256-Z4ZNi2CI6+wJs7OlNcAJ7UxD7IEHIc7LdAHgBAgINEc=";
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/azdo-tui $out/bin/azdo
+  '';
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "A TUI for working with Azure DevOps/GitHub";
+    mainProgram = "azdo";
+    homepage = "https://github.com/elpulgo/azdo";
+    changelog = "https://github.com/elpulgo/azdo/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kangazero
+    ];
+  };
+})
