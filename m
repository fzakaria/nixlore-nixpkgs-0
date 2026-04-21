From: "airRnot1106" <62370527+airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensrc: init at 0.7.2
Date: Tue, 21 Apr 2026 12:40:15 +0000
Message-ID: <512080.patch.382a86a5fe76@nixpkgs.nixlore.dev>
In-Reply-To: <512080@nixpkgs.nixlore.dev>
References: <512080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512080/commits/382a86a5fe760abfe659b71e81d861827fd30e0f
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensrc/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/op/opensrc/package.nix

diff --git a/pkgs/by-name/op/opensrc/package.nix b/pkgs/by-name/op/opensrc/package.nix
new file mode 100644
index 000000000000..88ce3218d763
--- /dev/null
+++ b/pkgs/by-name/op/opensrc/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opensrc";
+  version = "0.7.2";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "vercel-labs";
+    repo = "opensrc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t7QVes9MN8JsJMGtKsTUnErZDRbzGXsIOBpKJxumvFg=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/packages/opensrc/cli";
+
+  cargoHash = "sha256-ol4MoeOqKtmVhdljp/264/vNoRsPPJHY6rsmuaohT/E=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fetch source code for npm packages to give AI coding agents deeper context";
+    homepage = "https://github.com/vercel-labs/opensrc";
+    changelog = "https://github.com/vercel-labs/opensrc/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ airrnot ];
+    mainProgram = "opensrc";
+    platforms = lib.platforms.all;
+  };
+})
