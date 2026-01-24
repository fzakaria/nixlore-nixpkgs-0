From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] roots: init at 0.4.1
Date: Sat, 24 Jan 2026 19:01:49 +0000
Message-ID: <483433.patch.ff20d65e8553@nixpkgs.nixlore.dev>
In-Reply-To: <483433@nixpkgs.nixlore.dev>
References: <483433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483433/commits/ff20d65e8553a8c30acaa57d5e1284999c228088
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

roots is a tool for exploring multiple root directories, such as those
in a monorepo project.
---
 pkgs/by-name/ro/roots/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ro/roots/package.nix

diff --git a/pkgs/by-name/ro/roots/package.nix b/pkgs/by-name/ro/roots/package.nix
new file mode 100644
index 000000000000..524e29f09840
--- /dev/null
+++ b/pkgs/by-name/ro/roots/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "roots";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "k1LoW";
+    repo = "roots";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ACMRfWY/lhc3C/KVhuUyS1rgkSHGWPxZrmYt+pXupJI=";
+  };
+
+  vendorHash = "sha256-uxcT5VzlTCxxnx09p13mot0wVbbas/otoHdg7QSDt4E=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for exploring multiple root directories in monorepo projects";
+    homepage = "https://github.com/k1LoW/roots";
+    changelog = "https://github.com/k1LoW/roots/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryoppippi ];
+    mainProgram = "roots";
+  };
+})
