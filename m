From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pages-cli: init at 1.3.0
Date: Mon, 17 Nov 2025 09:57:58 +0000
Message-ID: <462536.patch.3bbd62144348@nixpkgs.nixlore.dev>
In-Reply-To: <462536@nixpkgs.nixlore.dev>
References: <462536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462536/commits/3bbd62144348919654c436c0236485acbbb7b04d
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pages-cli/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-pages-cli/package.nix

diff --git a/pkgs/by-name/gi/git-pages-cli/package.nix b/pkgs/by-name/gi/git-pages-cli/package.nix
new file mode 100644
index 000000000000..83672151904c
--- /dev/null
+++ b/pkgs/by-name/gi/git-pages-cli/package.nix
@@ -0,0 +1,42 @@
+{
+  buildGoModule,
+  fetchFromGitea,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "git-pages-cli";
+  version = "1.3.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "git-pages";
+    repo = "git-pages-cli";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Uwp7/l4AsVwKPWKkPjPJqPqR7f+N4ksgq44HctLBiGo=";
+  };
+
+  vendorHash = "sha256-5vjUhN3lCr41q91lOD7v0F9c6a8GJj7wBGnnzgFBhJU=";
+
+  ldflags = [
+    "-X"
+    "main.versionOverride=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line application for uploading a site to a git-pages server";
+    homepage = "https://codeberg.org/git-pages/git-pages-cli";
+    changelog = "https://codeberg.org/git-pages/git-pages-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd0;
+    mainProgram = "git-pages-cli";
+    maintainers = with lib.maintainers; [ dramforever ];
+  };
+})
