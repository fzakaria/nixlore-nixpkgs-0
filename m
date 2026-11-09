From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] depsguard: init at 0.1.40
Date: Mon, 09 Nov 2026 18:41:10 +0000
Message-ID: <585626.patch.ecf03640ac4f@nixpkgs.nixlore.dev>
In-Reply-To: <585626@nixpkgs.nixlore.dev>
References: <585626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585626/commits/ecf03640ac4f32a9392871651d8451b6be6ce4ab
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/de/depsguard/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/de/depsguard/package.nix

diff --git a/pkgs/by-name/de/depsguard/package.nix b/pkgs/by-name/de/depsguard/package.nix
new file mode 100644
index 000000000000..181c463c78a4
--- /dev/null
+++ b/pkgs/by-name/de/depsguard/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nodejs,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "depsguard";
+  version = "0.1.40";
+
+  src = fetchFromGitHub {
+    owner = "arnica";
+    repo = "depsguard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ry20L5aUzrZZYQIR1Q9Ly4Pu1dDM1hPdyCNOr6wrLlU=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-9LUbu21Uhi5vuQz+Y2vGSHCDEiOUyVCwNwlbWZaHyRQ=";
+
+  # tests expect a package manager on PATH to report findings
+  nativeCheckInputs = [
+    nodejs
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Harden package manager configs against supply chain attacks";
+    homepage = "https://depsguard.com";
+    changelog = "https://github.com/arnica/depsguard/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jtrv ];
+    mainProgram = "depsguard";
+  };
+})
