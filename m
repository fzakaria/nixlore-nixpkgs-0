From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-group-imports: init at 0.1.5
Date: Mon, 31 Aug 2026 05:43:28 +0000
Message-ID: <558247.patch.ae5d80e00e53@nixpkgs.nixlore.dev>
In-Reply-To: <558247@nixpkgs.nixlore.dev>
References: <558247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558247/commits/ae5d80e00e53fed672ac4596f2198eef08a622bc
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo-group-import is a tool to group rust imports
---
 .../ca/cargo-group-imports/package.nix        | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-group-imports/package.nix

diff --git a/pkgs/by-name/ca/cargo-group-imports/package.nix b/pkgs/by-name/ca/cargo-group-imports/package.nix
new file mode 100644
index 000000000000..610f7fecb633
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-group-imports/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchpatch2,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "cargo-group-imports";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "cpg314";
+    repo = "cargo-group-imports";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y4/un5Z0MdnDPfPmWXtDRxXNdIEpGAC4x+2TY//cAVs=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      name = "adjust-tests.patch";
+      url = "https://github.com/cpg314/cargo-group-imports/commit/5816db94f9b36c4157d71f8dfa22392e718a084a.patch?full_index=1";
+      hash = "sha256-gHre9i+k7sIUwNgZqNNstybeabE2+HqAPkom9mkd67Q=";
+    })
+    # https://github.com/cpg314/cargo-group-imports/pull/5
+    (fetchpatch2 {
+      name = "fixup-warning.patch";
+      url = "https://github.com/cpg314/cargo-group-imports/commit/64a90b6b308950062eafcfffa975e70c2d9a6201.patch?full_index=1";
+      hash = "sha256-S4QUmHPm2bDJA1GzCUaAFVJKtR0FO6ZDESiH8Xe+cMg=";
+    })
+  ];
+
+  cargoHash = "sha256-r9/Lhf3vJLC+F6a4alVtdCiodV/uLLMXUjh2xx58kPg=";
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Group imports in Rust workspaces";
+    homepage = "https://github.com/cpg314/cargo-group-imports";
+    changelog = "https://github.com/cpg314/cargo-group-imports/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      baloo
+    ];
+    mainProgram = "cargo-group-imports";
+  };
+})
