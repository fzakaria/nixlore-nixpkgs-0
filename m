From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbomit: init at 0.2.1
Date: Mon, 17 Aug 2026 23:22:27 +0000
Message-ID: <553751.patch.1ac6b0a104da@nixpkgs.nixlore.dev>
In-Reply-To: <553751@nixpkgs.nixlore.dev>
References: <553751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553751/commits/1ac6b0a104da9e40947ccbe05d337dfce40b9007
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to generate SBOMs

https://github.com/SBOMit/sbomit
---
 pkgs/by-name/sb/sbomit/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbomit/package.nix

diff --git a/pkgs/by-name/sb/sbomit/package.nix b/pkgs/by-name/sb/sbomit/package.nix
new file mode 100644
index 000000000000..f697e29c881e
--- /dev/null
+++ b/pkgs/by-name/sb/sbomit/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sbomit";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SBOMit";
+    repo = "sbomit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/tst1XGwW8LTuEFbY1KA+C93TNapVJsYstFY9oPH8yA=";
+  };
+
+  vendorHash = "sha256-R3WBmmoh+YJMJlo+OgSXU50YcEfLQWAxkBYHPAT3NZM=";
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to generate SBOMs";
+    homepage = "https://github.com/SBOMit/sbomit";
+    changelog = "https://github.com/SBOMit/sbomit/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "sbomit";
+  };
+})
