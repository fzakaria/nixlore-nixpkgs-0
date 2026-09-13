From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pretty: init at 0.3.0
Date: Sun, 13 Sep 2026 07:23:24 +0000
Message-ID: <562807.patch.bb3e38656fea@nixpkgs.nixlore.dev>
In-Reply-To: <562807@nixpkgs.nixlore.dev>
References: <562807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562807/commits/bb3e38656fea083add83757865046643d27cada7
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-pretty/package.nix | 34 ++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-pretty/package.nix

diff --git a/pkgs/by-name/ca/cargo-pretty/package.nix b/pkgs/by-name/ca/cargo-pretty/package.nix
new file mode 100644
index 000000000000..a52fa0d0b460
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-pretty/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-pretty";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "romancitodev";
+    repo = "cargo-pretty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6Nv/Yo2Z10YbEnqYGWwN3AxnJfv1aXPvn/JAcZ87Y4k=";
+  };
+
+  cargoHash = "sha256-d9u8pyxzx+SNvQiCobTMul+KSuXMkGc//GAtBKIWd6k=";
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cargo build wrapper with a live, animated status view";
+    homepage = "https://crates.io/crates/cargo-pretty-build";
+    downloadPage = "https://github.com/romancitodev/cargo-pretty/releases";
+    changelog = "https://github.com/romancitodev/cargo-pretty/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ VZstless ];
+    mainProgram = "cargo-pretty";
+  };
+})
