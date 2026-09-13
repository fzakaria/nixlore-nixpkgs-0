From: =?utf-8?q?Andr=C3=A9s_Zambrano?= <andreszb@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dynacat: init at 3.0.0
Date: Sun, 13 Sep 2026 04:45:07 +0000
Message-ID: <562771.patch.7164c9359dd5@nixpkgs.nixlore.dev>
In-Reply-To: <562771@nixpkgs.nixlore.dev>
References: <562771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562771/commits/7164c9359dd5854e7d75188ce19e7cc8f7aca662
X-GitHub-Login: andreszb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/dy/dynacat/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/dy/dynacat/package.nix

diff --git a/pkgs/by-name/dy/dynacat/package.nix b/pkgs/by-name/dy/dynacat/package.nix
new file mode 100644
index 000000000000..b349e6455c42
--- /dev/null
+++ b/pkgs/by-name/dy/dynacat/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dynacat";
+  version = "3.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Panonim";
+    repo = "dynacat";
+    tag = finalAttrs.version;
+    hash = "sha256-rsZTIEXxyLYYqyoy8NGUN6jOWTx1WPDyom56D1mevbI=";
+  };
+
+  vendorHash = "sha256-mpEeOPYhqJABNxheSHYWngyYJQJJTqtiW7dlm+O4LpI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/Panonim/dynacat/internal/dynacat.buildVersion=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Self-hosted dashboard focused on dynamic updates and integrations, forked from Glance";
+    homepage = "https://github.com/Panonim/dynacat";
+    changelog = "https://github.com/Panonim/dynacat/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ andreszb ];
+    mainProgram = "dynacat";
+  };
+})
