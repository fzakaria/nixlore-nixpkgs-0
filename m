From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hvt: init at 0.2.0
Date: Sun, 25 Oct 2026 15:53:54 +0000
Message-ID: <578863.patch.3e20ca018a39@nixpkgs.nixlore.dev>
In-Reply-To: <578863@nixpkgs.nixlore.dev>
References: <578863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578863/commits/3e20ca018a3964928787b6bb56d5d6bf6ced2bab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to do HTTP Verb Tampering

https://github.com/affolter-engineering/hvt
---
 pkgs/by-name/hv/hvt/package.nix | 37 +++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/hv/hvt/package.nix

diff --git a/pkgs/by-name/hv/hvt/package.nix b/pkgs/by-name/hv/hvt/package.nix
new file mode 100644
index 000000000000..b0d7c1cda90b
--- /dev/null
+++ b/pkgs/by-name/hv/hvt/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hvt";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "affolter-engineering";
+    repo = "hvt";
+    tag = finalAttrs.version;
+    hash = "sha256-CIPxM1cdUpb8KyKj3DpM/bGpZmRH7b2xwEOTt5/623g=";
+  };
+
+  cargoHash = "sha256-tPcE6DbnXcZ2mS8czfVRFQ6OaRyeju925zagOP0ytQM=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to do HTTP Verb Tampering";
+    homepage = "https://github.com/affolter-engineering/hvt";
+    changelog = "https://github.com/affolter-engineering/hvt/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "hvt";
+  };
+})
