From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oas2html: init at 0.1.0
Date: Sun, 11 Oct 2026 10:26:33 +0000
Message-ID: <572761.patch.1e93786ec815@nixpkgs.nixlore.dev>
In-Reply-To: <572761@nixpkgs.nixlore.dev>
References: <572761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572761/commits/1e93786ec815fe3a28461c37ecb68be46502a3e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to convert OpenAPI specifications (Swagger 2.0/OpenAPI 3.x)
to self-contained HTML documentation

https://github.com/affolter-engineering/oas2html
---
 pkgs/by-name/oa/oas2html/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/oa/oas2html/package.nix

diff --git a/pkgs/by-name/oa/oas2html/package.nix b/pkgs/by-name/oa/oas2html/package.nix
new file mode 100644
index 000000000000..3c38236c9bd5
--- /dev/null
+++ b/pkgs/by-name/oa/oas2html/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oas2html";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "affolter-engineering";
+    repo = "oas2html";
+    tag = finalAttrs.version;
+    hash = "sha256-qC7w/FQruhyqo9hV1R1uP8hipyzrQ+CG0Osbi1+UkLY=";
+  };
+
+  cargoHash = "sha256-D7R3Rvi/KVHIES1mq3orvuXmCJE7/PJ/nstTQL93Sdc=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to convert OpenAPI specifications (Swagger 2.0/OpenAPI 3.x) to self-contained HTML documentation";
+    homepage = "https://github.com/affolter-engineering/oas2html";
+    changelog = "https://github.com/affolter-engineering/oas2html/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "oas2html";
+  };
+})
