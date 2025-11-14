From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-smart-release: init at 0.21.8
Date: Fri, 14 Nov 2025 06:40:19 +0000
Message-ID: <461485.patch.b929862fa034@nixpkgs.nixlore.dev>
In-Reply-To: <461485@nixpkgs.nixlore.dev>
References: <461485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461485/commits/b929862fa034ba08e48873eccc5211bd00c0a421
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/cargo-smart-release/package.nix        | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-smart-release/package.nix

diff --git a/pkgs/by-name/ca/cargo-smart-release/package.nix b/pkgs/by-name/ca/cargo-smart-release/package.nix
new file mode 100644
index 000000000000..17d9f05c3121
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-smart-release/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-smart-release";
+  version = "0.21.8";
+
+  src = fetchFromGitHub {
+    owner = "GitoxideLabs";
+    repo = "cargo-smart-release";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T7rdNncK3nukjQb90A49jlLqs4Gy/HUUs7yiDi76GrU=";
+  };
+
+  cargoHash = "sha256-oFuOf7RtV0nRHk0woV11gdqw0mtFskTydC6L/cZf6JE=";
+
+  nativeBuildInputs = [
+    git
+    pkg-config
+  ];
+
+  buildInputs = [ openssl ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Release complex cargo-workspaces automatically with changelog generation";
+    homepage = "https://github.com/GitoxideLabs/cargo-smart-release";
+    changelog = "https://github.com/GitoxideLabs/cargo-smart-release/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ higherorderlogic ];
+    mainProgram = "cargo-smart-release";
+  };
+})
