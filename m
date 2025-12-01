From: "Aaron Kaiser" <a_kaiser@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-xwing: init at 0.2.1
Date: Mon, 01 Dec 2025 11:04:13 +0000
Message-ID: <466779.patch.10fbaa358748@nixpkgs.nixlore.dev>
In-Reply-To: <466779@nixpkgs.nixlore.dev>
References: <466779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466779/commits/10fbaa358748fc7dc6d9e083032efbd782651557
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-xwing/package.nix | 32 ++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ag/age-plugin-xwing/package.nix

diff --git a/pkgs/by-name/ag/age-plugin-xwing/package.nix b/pkgs/by-name/ag/age-plugin-xwing/package.nix
new file mode 100644
index 000000000000..d684eb8b9e65
--- /dev/null
+++ b/pkgs/by-name/ag/age-plugin-xwing/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "age-plugin-xwing";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "Rixxc";
+    repo = "age-plugin-xwing";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SUYFdCckz4H1f5gzR8aCUQdJyvevvjRDugBu109KSPA=";
+  };
+
+  cargoHash = "sha256-sm7ZL7eqMiyafxMoYMOpIx3QgEhUItArbjXtb21ktgE=";
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "X-Wing plugin for age";
+    homepage = "https://github.com/Rixxc/age-plugin-xwing";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ rixxc ];
+    mainProgram = "age-plugin-xwing";
+  };
+})
