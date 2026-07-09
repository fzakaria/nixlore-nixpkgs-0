From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcard-viewer: init at 0.1.2
Date: Thu, 09 Jul 2026 11:31:23 +0000
Message-ID: <539956.patch.89b895f1105d@nixpkgs.nixlore.dev>
In-Reply-To: <539956@nixpkgs.nixlore.dev>
References: <539956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539956/commits/89b895f1105def9980c7c09e3b32ff8eaf0a24ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command-line vCard tool that parses and displays vCards

https://github.com/affolter-engineering/vcard-viewer
---
 pkgs/by-name/vc/vcard-viewer/package.nix | 38 ++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/vc/vcard-viewer/package.nix

diff --git a/pkgs/by-name/vc/vcard-viewer/package.nix b/pkgs/by-name/vc/vcard-viewer/package.nix
new file mode 100644
index 000000000000..39a8f586f16b
--- /dev/null
+++ b/pkgs/by-name/vc/vcard-viewer/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vcard-viewer";
+  version = "0.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "affolter-engineering";
+    repo = "vcard-viewer";
+    tag = finalAttrs.version;
+    hash = "sha256-QJSAp8JZZfg22TYBDfstL5V4e8sAOAp6OEvjCSvGtc0=";
+  };
+
+  cargoHash = "sha256-D2XR3cGmj3xZS49sRvKwCRXDAPEAK9MWAciMxfixrTY=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line vCard tool that parses and displays vCards";
+    homepage = "https://github.com/affolter-engineering/vcard-viewer";
+    changelog = "https://github.com/affolter-engineering/vcard-viewer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "vcard-viewer";
+  };
+})
