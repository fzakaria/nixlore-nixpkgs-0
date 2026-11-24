From: "Wes Mason" <wes@1stvamp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] knixl: init at 1.11.3
Date: Tue, 24 Nov 2026 17:51:13 +0000
Message-ID: <592656.patch.a86e01c551db@nixpkgs.nixlore.dev>
In-Reply-To: <592656@nixpkgs.nixlore.dev>
References: <592656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592656/commits/a86e01c551db8d32e65e287214cb32285aa4ff39
X-GitHub-Login: 1stvamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/kn/knixl/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/kn/knixl/package.nix

diff --git a/pkgs/by-name/kn/knixl/package.nix b/pkgs/by-name/kn/knixl/package.nix
new file mode 100644
index 000000000000..34d75153361f
--- /dev/null
+++ b/pkgs/by-name/kn/knixl/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  nixfmt,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "knixl";
+  version = "1.11.3";
+
+  src = fetchFromGitHub {
+    owner = "1stvamp";
+    repo = "knixl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RBMKQssJQ/+jPYKmTE+GcsCuSepBhEY1PaPJ2y6tpFs=";
+  };
+
+  cargoHash = "sha256-WFTcyG2uXp7WRkO4skP9DXBDUco1BUe0aAVl4FhSKJ0=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # always prefer nixfmt in project prefix, as nixfmt is pinned in the lockfile as knixl formats
+  # what it generates and different versions of nixfmt would create drift and version skew.
+  postInstall = ''
+    wrapProgram $out/bin/knixl --suffix PATH : ${lib.makeBinPath [ nixfmt ]}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate maintainable, human-readable Nix from small amounts of opinionated KDL";
+    homepage = "https://knixl.dev";
+    changelog = "https://github.com/1stvamp/knixl/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ _1stvamp ];
+    mainProgram = "knixl";
+  };
+})
