From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knope: init at 0.22.4
Date: Thu, 09 Apr 2026 00:40:58 +0000
Message-ID: <508140.patch.782e108715d9@nixpkgs.nixlore.dev>
In-Reply-To: <508140@nixpkgs.nixlore.dev>
References: <508140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508140/commits/782e108715d99f9191ed8bf7b71e20b81a166f53
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knope/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/kn/knope/package.nix

diff --git a/pkgs/by-name/kn/knope/package.nix b/pkgs/by-name/kn/knope/package.nix
new file mode 100644
index 000000000000..8bbfe376e23a
--- /dev/null
+++ b/pkgs/by-name/kn/knope/package.nix
@@ -0,0 +1,53 @@
+{
+  fetchFromGitHub,
+  git,
+  lib,
+  libgit2,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "knope";
+  version = "0.22.4";
+
+  src = fetchFromGitHub {
+    owner = "knope-dev";
+    repo = "knope";
+    tag = "knope/v${finalAttrs.version}";
+    hash = "sha256-2lZhetmctKSfLXd7jvepm1+Vc0db1teryx6tehEHCJM=";
+  };
+
+  cargoHash = "sha256-L7IT7nWinyWiuIwlBmGmHDyKB+o3LJBanHVFRQpWB+c=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
+  env.LIBGIT2_NO_VENDOR = 1;
+
+  nativeCheckInputs = [ git ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  __structuredAttrs = true;
+  doInstallCheck = true;
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "knope/v(.*)"
+    ];
+  };
+
+  meta = {
+    changelog = "https://github.com/knope-dev/knope/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Automation for changelogs and releases using conventional commits and/or changesets";
+    homepage = "https://knope.tech/";
+    mainProgram = "knope";
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
+    license = lib.licenses.mit;
+  };
+})
