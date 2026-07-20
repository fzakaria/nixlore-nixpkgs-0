From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sem-vcs: init at 0.21.0
Date: Mon, 20 Jul 2026 02:37:21 +0000
Message-ID: <543678.patch.568855c7d1e5@nixpkgs.nixlore.dev>
In-Reply-To: <543678@nixpkgs.nixlore.dev>
References: <543678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543678/commits/568855c7d1e55d7ff2b6f5a5ed5d82fd2bc11c7b
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sem-vcs/package.nix | 71 +++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/se/sem-vcs/package.nix

diff --git a/pkgs/by-name/se/sem-vcs/package.nix b/pkgs/by-name/se/sem-vcs/package.nix
new file mode 100644
index 000000000000..e442308f3925
--- /dev/null
+++ b/pkgs/by-name/se/sem-vcs/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+  pkg-config,
+  openssl,
+  zstd,
+  libgit2,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sem-vcs";
+  version = "0.21.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ataraxy-labs";
+    repo = "sem";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3lAcIxNM/4IFSj+7rMOjXsLZiIcAC4EESJBzWYkuDK0=";
+  };
+
+  cargoHash = "sha256-0/nTkOrGIWDJ3b1LbcIjR4yIZ8s/e5CcbgJ4m1AfxBs=";
+
+  cargoRoot = "crates";
+  buildAndTestSubdir = "crates";
+
+  # Disable self-update feature for package-managed builds
+  buildNoDefaultFeatures = true;
+
+  cargoBuildFlags = [
+    "--bin"
+    "sem"
+
+    "--bin"
+    "sem-mcp"
+  ];
+
+  # Integration tests expect git repository state and telemetry configuration
+  doCheck = false;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    openssl
+    zstd
+    libgit2
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Semantic version control CLI";
+    homepage = "https://github.com/ataraxy-labs/sem";
+    changelog = "https://github.com/ataraxy-labs/sem/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [ malix ];
+    mainProgram = "sem";
+  };
+})
