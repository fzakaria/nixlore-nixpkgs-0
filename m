From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changelog-merge: init at 0.1.0
Date: Mon, 19 Oct 2026 13:11:34 +0000
Message-ID: <575991.patch.53733261aee8@nixpkgs.nixlore.dev>
In-Reply-To: <575991@nixpkgs.nixlore.dev>
References: <575991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575991/commits/53733261aee86b79e1884435b53245bd957f9936
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ch/changelog-merge/package.nix | 37 +++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ch/changelog-merge/package.nix

diff --git a/pkgs/by-name/ch/changelog-merge/package.nix b/pkgs/by-name/ch/changelog-merge/package.nix
new file mode 100644
index 000000000000..555c9a360dd3
--- /dev/null
+++ b/pkgs/by-name/ch/changelog-merge/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchCrate,
+  gitMinimal,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "changelog-merge";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-msv8rLlkKX7AwCZOR3IELGRgGlpaY/+IiIG4BLAX5i0=";
+  };
+
+  cargoHash = "sha256-cmSYgkTuEprJgaQ784nEa5ouF0aI44iNuRR/3IcNp1k=";
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Semantic three-way merging for Keep a Changelog";
+    homepage = "https://github.com/cachix/changelog-merge";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.domenkozar ];
+    mainProgram = "changelog-merge";
+  };
+})
