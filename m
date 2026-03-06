From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-oxichrome: init at 0.2.0
Date: Fri, 06 Mar 2026 17:09:43 +0000
Message-ID: <497275.patch.c729fdb2f1ad@nixpkgs.nixlore.dev>
In-Reply-To: <497275@nixpkgs.nixlore.dev>
References: <497275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497275/commits/c729fdb2f1ad2a372ded923ef0f6d49412bccd6c
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-oxichrome/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-oxichrome/package.nix

diff --git a/pkgs/by-name/ca/cargo-oxichrome/package.nix b/pkgs/by-name/ca/cargo-oxichrome/package.nix
new file mode 100644
index 000000000000..bfd20365d10c
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-oxichrome/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  nix-update-script,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-oxichrome";
+  version = "0.2.0";
+
+  # Use fetchCrate over fetchFromGitHub as Git repo does not contain a Cargo.lock file
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-uMKHRuyFiRNz6QST9fCvUnx/ggdYw2mAHfLi9wHz4AY=";
+  };
+
+  cargoHash = "sha256-nMDjQNkqDxTfPnmaT857xo62xYtH3qvw9SqqPwVYRNc=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Develop browser extensions entirely in Rust";
+    longDescription = ''
+      Framework to build browser extensions entirely in Rust
+      with proc macros, type-safe Chrome API bindings, and Leptos for reactive UI.
+      Compiles to WebAssembly with zero hand-written JavaScript"
+    '';
+    homepage = "https://oxichrome.dev";
+    downloadPage = "https://github.com/0xsouravm/oxichrome";
+    changelog = "https://github.com/0xsouravm/oxichrome/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "cargo-oxichrome";
+  };
+})
