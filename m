From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paranoia: init at 0.9.0
Date: Mon, 16 Nov 2026 01:28:13 +0000
Message-ID: <588838.patch.596bb1d7ce79@nixpkgs.nixlore.dev>
In-Reply-To: <588838@nixpkgs.nixlore.dev>
References: <588838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588838/commits/596bb1d7ce79da36db571f17620c511aa2051859
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverse engineering tool

https://github.com/altumptic/paranoia
---
 pkgs/by-name/pa/paranoia/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pa/paranoia/package.nix

diff --git a/pkgs/by-name/pa/paranoia/package.nix b/pkgs/by-name/pa/paranoia/package.nix
new file mode 100644
index 000000000000..de82e08e597c
--- /dev/null
+++ b/pkgs/by-name/pa/paranoia/package.nix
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
+  pname = "paranoia";
+  version = "0.9.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "altumptic";
+    repo = "paranoia";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-roGCN4hIjoRHfAXop8b4twAfmkOnuot0OhsAN87YcsE=";
+  };
+
+  cargoHash = "sha256-mnP7P6l+AE+icL3HMgXiW24n9tT/IXt+J4OLs809+3w=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Reverse engineering tool";
+    homepage = "https://github.com/altumptic/paranoia";
+    changelog = "https://github.com/altumptic/paranoia/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "paranoia";
+  };
+})
