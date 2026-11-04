From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hledger-lsp: init at 0.4.0
Date: Wed, 04 Nov 2026 03:21:46 +0000
Message-ID: <582971.patch.0a500bda7dfc@nixpkgs.nixlore.dev>
In-Reply-To: <582971@nixpkgs.nixlore.dev>
References: <582971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582971/commits/0a500bda7dfcb5b6a87f1b02938138a8cfa2ec3d
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages https://github.com/juev/hledger-lsp/releases/tag/v0.4.0

Signed-off-by: Sumner Evans <me@sumnerevans.com>
Co-authored-by: kybe <kybe@kybe.xyz>
Assisted-by: Claude Code
Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 pkgs/by-name/hl/hledger-lsp/package.nix | 48 +++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/hl/hledger-lsp/package.nix

diff --git a/pkgs/by-name/hl/hledger-lsp/package.nix b/pkgs/by-name/hl/hledger-lsp/package.nix
new file mode 100644
index 000000000000..83f6f6cdeb77
--- /dev/null
+++ b/pkgs/by-name/hl/hledger-lsp/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "hledger-lsp";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "juev";
+    repo = "hledger-lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6uVLHx2W6SKmeeJYWnyaNUI6fWP/WXBqiMRN6+FIxqY=";
+  };
+
+  vendorHash = "sha256-imF6wCMC+5J94TQjZU0SXOwlw5SR/EB60GeYVS3O/iA=";
+
+  subPackages = [
+    "cmd/hledger-lsp"
+    "cmd/hledger-fmt"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language server and formatter for hledger journal files";
+    homepage = "https://github.com/juev/hledger-lsp";
+    changelog = "https://github.com/juev/hledger-lsp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sumnerevans ];
+    mainProgram = "hledger-lsp";
+  };
+})
