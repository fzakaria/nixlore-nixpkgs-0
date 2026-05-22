From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] simit: provide runtime tools and fix changelog link
Date: Fri, 22 May 2026 08:56:37 +0000
Message-ID: <522962.patch.075a5132e4d1@nixpkgs.nixlore.dev>
In-Reply-To: <522962@nixpkgs.nixlore.dev>
References: <522962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522962/commits/075a5132e4d1ba34821223eb2185e6da01456773
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supply Cargo, Clippy and Git as PATH fallbacks while retaining caller
toolchain preference. The published 0.8.0 source invokes those tools at
runtime. Exercise version planning with an empty caller PATH during the
install check, and use upstream's actual 0.8.0 changelog tag.

Assisted-by: OpenCode (GPT-6.1 Sol)
Assisted-by: Codex CLI (gpt-5.6-sol)
---
 pkgs/by-name/si/simit/package.nix | 35 ++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simit/package.nix b/pkgs/by-name/si/simit/package.nix
index 54f8cce8e2b4..5f7023fec0f9 100644
--- a/pkgs/by-name/si/simit/package.nix
+++ b/pkgs/by-name/si/simit/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   fetchCrate,
+  cargo,
   clippy,
+  makeBinaryWrapper,
   nix-update-script,
   rustPlatform,
   versionCheckHook,
@@ -22,6 +24,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-1BqrVbaa/Calo2T8ktIyYcmS765khQdqkabe7gv9cKw=";
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/simit" \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          cargo
+          clippy
+          git
+        ]
+      }
+  '';
+
   nativeCheckInputs = [
     clippy
     git
@@ -30,12 +45,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  postInstallCheck = ''
+    runtimeCheckDir=$(mktemp -d)
+    mkdir -p "$runtimeCheckDir/src" "$runtimeCheckDir/home"
+    cat > "$runtimeCheckDir/Cargo.toml" <<'EOF'
+    [package]
+    name = "runtime-check"
+    version = "0.1.0"
+    edition = "2021"
+    EOF
+    touch "$runtimeCheckDir/src/lib.rs"
+    (
+      cd "$runtimeCheckDir"
+      env -i HOME="$runtimeCheckDir/home" PATH="" \
+        "$out/bin/simit" commit --dry-run patch > plan.txt
+      grep -F 'package runtime-check: 0.1.0 -> 0.1.1' plan.txt
+    )
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Semver-aware git commit helper for Rust projects";
     homepage = "https://codeberg.org/caniko/simit";
-    changelog = "https://codeberg.org/caniko/simit/src/tag/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://codeberg.org/caniko/simit/src/tag/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ caniko ];
     mainProgram = "simit";
