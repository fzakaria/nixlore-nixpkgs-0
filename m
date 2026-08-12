From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criticalup: init at 1.6.0
Date: Wed, 12 Aug 2026 08:49:08 +0000
Message-ID: <551790.patch.7a2f71971615@nixpkgs.nixlore.dev>
In-Reply-To: <551790@nixpkgs.nixlore.dev>
References: <551790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551790/commits/7a2f7197161552334d1196aa786c5a61e996e7c1
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/cr/criticalup/package.nix | 52 ++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cr/criticalup/package.nix

diff --git a/pkgs/by-name/cr/criticalup/package.nix b/pkgs/by-name/cr/criticalup/package.nix
new file mode 100644
index 000000000000..bbd04d06859e
--- /dev/null
+++ b/pkgs/by-name/cr/criticalup/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchpatch,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "criticalup";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "ferrocene";
+    repo = "criticalup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FPHnSp6/26NqJE24Qtd7dbpbFkjYL0Jsrs8k0HZE+Ks=";
+  };
+  cargoHash = "sha256-7sG+qGn2sqawuVFDZ4aXAqxCkBjJdxnts7llJz1o2Hg=";
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  # TODO remove patch with next release after 1.6.0
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/ferrocene/criticalup/pull/184.patch";
+      hash = "sha256-zLEF6KYfOglb9o3hqpAEsYAINFnEAWqQ2Jtax+/8jbs=";
+    })
+  ];
+
+  env.RUSTFLAGS = "--cfg=hyper_unstable_tracing";
+  cargoBuildFlags = [ "--package=criticalup" ];
+
+  # This check fails due to being ran in a temporary subdir.
+  checkFlags = [ "--skip=run::simple_run_command_did_not_run_install" ];
+
+  meta = {
+    description = "Toolchain manager for the safety-critical Rust toolchain Ferrocene, similar to rustup";
+    homepage = "https://criticalup.ferrocene.dev/";
+    changelog = "https://criticalup.ferrocene.dev/changelog.html";
+    license =
+      with lib.licenses;
+      OR [
+        lib.licenses.asl20
+        lib.licenses.mit
+      ];
+    maintainers = with lib.maintainers; [ wucke13 ];
+    mainProgram = "criticalup";
+    platforms = lib.platforms.linux;
+  };
+})
