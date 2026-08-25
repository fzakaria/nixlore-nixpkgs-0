From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xssearch: init at 0.1.9
Date: Tue, 25 Aug 2026 18:15:21 +0000
Message-ID: <556477.patch.6520566c13ec@nixpkgs.nixlore.dev>
In-Reply-To: <556477@nixpkgs.nixlore.dev>
References: <556477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556477/commits/6520566c13ec60b6ecc914a6f324c6834b6754d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Advanced XSS detection tool

https://github.com/affolter-engineering/xssearch
---
 pkgs/by-name/xs/xssearch/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/xs/xssearch/package.nix

diff --git a/pkgs/by-name/xs/xssearch/package.nix b/pkgs/by-name/xs/xssearch/package.nix
new file mode 100644
index 000000000000..2dd5ccbacf38
--- /dev/null
+++ b/pkgs/by-name/xs/xssearch/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xssearch";
+  version = "0.1.9";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "affolter-engineering";
+    repo = "xssearch";
+    tag = finalAttrs.version;
+    hash = "sha256-09knkYBnIjZsdAlczYIeqtn0XGAvCD+RF3o9sGSUorw=";
+  };
+
+  cargoHash = "sha256-t+IcNrjHlVVKrYuLiRrlteT4jQLRiWUsj9RTTTflTiA=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Advanced XSS detection tool";
+    homepage = "https://github.com/affolter-engineering/xssearch";
+    changelog = "https://github.com/affolter-engineering/xssearch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "xssearch";
+  };
+})
