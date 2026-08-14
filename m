From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbom: init at 0.1.1
Date: Fri, 14 Aug 2026 12:58:23 +0000
Message-ID: <552643.patch.f2e8b647dba0@nixpkgs.nixlore.dev>
In-Reply-To: <552643@nixpkgs.nixlore.dev>
References: <552643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552643/commits/f2e8b647dba03e3d20656e9f6ac3fa4363b6f295
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CBOM Generator & PQC Readiness Scanner

https://github.com/qelens/cbom
---
 pkgs/by-name/cb/cbom/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/cb/cbom/package.nix

diff --git a/pkgs/by-name/cb/cbom/package.nix b/pkgs/by-name/cb/cbom/package.nix
new file mode 100644
index 000000000000..9b6c0f09e5de
--- /dev/null
+++ b/pkgs/by-name/cb/cbom/package.nix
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
+  pname = "cbom";
+  version = "0.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "qelens";
+    repo = "cbom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xwMuipbwgzhaORPQ9U0eVi+68Ml7J/SH+naWcjV5n2w=";
+  };
+
+  cargoHash = "sha256-+vvABoPyaeH6+CPITeT7OtsLfVfdZQfjF8DU1yE1Hmw=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CBOM Generator & PQC Readiness Scanner";
+    homepage = "https://github.com/qelens/cbom";
+    changelog = "https://github.com/qelens/cbom/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "cbom";
+  };
+})
