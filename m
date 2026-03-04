From: "Henrik VT" <commits@henrikvt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stax: init at v0.25.1
Date: Wed, 04 Mar 2026 18:17:46 +0000
Message-ID: <496630.patch.3c89e4efb877@nixpkgs.nixlore.dev>
In-Reply-To: <496630@nixpkgs.nixlore.dev>
References: <496630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496630/commits/3c89e4efb877645afa755e39c3ad1954caa71786
X-GitHub-Login: henrikvtcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stax/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/st/stax/package.nix

diff --git a/pkgs/by-name/st/stax/package.nix b/pkgs/by-name/st/stax/package.nix
new file mode 100644
index 000000000000..b77bd71e3590
--- /dev/null
+++ b/pkgs/by-name/st/stax/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  perl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stax";
+  version = "0.25.1";
+
+  src = fetchFromGitHub {
+    owner = "cesarferreira";
+    repo = "stax";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HHunRVDoijBOcIzj0xknj2O+m+A1nmkkxu97XZcvmJw=";
+  };
+
+  nativeBuildInputs = [ perl ];
+
+  cargoHash = "sha256-cJmK5uX3HCz4own2UtXFkHdGFETjina2/UW18f/g/bA=";
+
+  doInstallCheck = true;
+  doCheck = false;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Stacked-branch workflow for Git with an interactive TUI, smart PRs, and safe undo";
+    homepage = "https://github.com/cesarferreira/stax";
+    license = lib.licenses.mit;
+    mainProgram = "stax";
+    maintainers = with lib.maintainers; [
+      henrikvtcodes
+    ];
+  };
+})
