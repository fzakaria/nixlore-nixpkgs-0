From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdl-lsp: init at 6.7.1
Date: Sat, 05 Sep 2026 15:26:36 +0000
Message-ID: <560234.patch.98693ffa886b@nixpkgs.nixlore.dev>
In-Reply-To: <560234@nixpkgs.nixlore.dev>
References: <560234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560234/commits/98693ffa886b5b56aa54d8e86fecd77f2a9ed561
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdl-lsp/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/kd/kdl-lsp/package.nix

diff --git a/pkgs/by-name/kd/kdl-lsp/package.nix b/pkgs/by-name/kd/kdl-lsp/package.nix
new file mode 100644
index 000000000000..08bd088777ff
--- /dev/null
+++ b/pkgs/by-name/kd/kdl-lsp/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kdl-lsp";
+  version = "6.7.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kdl-org";
+    repo = "kdl-rs";
+    tag = "kdl-lsp-v${finalAttrs.version}";
+    hash = "sha256-LqKYhJ0puOaqgIfSdw4b8ctWfiRYZmvL8AK3C2v0sSE=";
+  };
+
+  cargoHash = "sha256-+5XdCrlnxtdlhj07G2VFL1ICb0Ji+dqxfwJLpZlthmA=";
+
+  cargoBuildFlags = "--package kdl-lsp";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=kdl-lsp-v([\\d.]+)" ];
+  };
+
+  meta = {
+    description = "LSP server for kdl document language";
+    homepage = "https://github.com/kdl-org/kdl-rs";
+    changelog = "https://github.com/kdl-org/kdl-rs/blob/kdl-lsp-v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.kpbaks ];
+    mainProgram = "kdl-lsp";
+  };
+})
