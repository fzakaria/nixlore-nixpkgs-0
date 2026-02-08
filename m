From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flux9s: init at 0.7.2
Date: Sun, 08 Feb 2026 18:16:41 +0000
Message-ID: <488410.patch.bb61703a4ce8@nixpkgs.nixlore.dev>
In-Reply-To: <488410@nixpkgs.nixlore.dev>
References: <488410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488410/commits/bb61703a4ce8b32596db32af4cc9c95b32f65365
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flux9s/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/fl/flux9s/package.nix

diff --git a/pkgs/by-name/fl/flux9s/package.nix b/pkgs/by-name/fl/flux9s/package.nix
new file mode 100644
index 000000000000..e56f7b898ece
--- /dev/null
+++ b/pkgs/by-name/fl/flux9s/package.nix
@@ -0,0 +1,35 @@
+{
+  fetchCrate,
+  lib,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "flux9s";
+  version = "0.7.2";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-B1BZuR+ieW4/ykYl0kltM7hou7oBT9qky9MY5V43r9g=";
+  };
+
+  cargoHash = "sha256-Re+vX59uJQyQsPBJTWjj8QphxqyN/KpbcS+jzRBlyEw=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "K9s-inspired terminal UI for monitoring Flux GitOps resources in real-time";
+    mainProgram = "flux9s";
+    homepage = "https://flux9s.ca/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
