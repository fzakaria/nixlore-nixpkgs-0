From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tectonic-unwrapped: Install shell completions
Date: Mon, 04 May 2026 18:14:28 +0000
Message-ID: <516591.patch.4a0f01a9f597@nixpkgs.nixlore.dev>
In-Reply-To: <516591@nixpkgs.nixlore.dev>
References: <516591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516591/commits/4a0f01a9f597605c7c9c2749f81f39087fa6fb99
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tectonic-unwrapped/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
index 27270b54c86b..68d0cd3f4d1e 100644
--- a/pkgs/by-name/te/tectonic-unwrapped/package.nix
+++ b/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -14,6 +14,7 @@
 
   # nativeBuildInputs
   pkg-config,
+  installShellFiles,
 
   # buildInputs
   fontconfig,
@@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    installShellFiles
   ];
 
   buildFeatures = [ "external-harfbuzz" ];
@@ -92,6 +94,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail Exec=tectonic Exec=$out/bin/tectonic
     install -Dm644 dist/appimage/tectonic.desktop -t $out/share/applications/
     install -Dm644 dist/appimage/tectonic.svg -t $out/share/icons/hicolor/scalable/apps/
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd nextonic \
+      --bash <($out/bin/nextonic show shell-completions bash) \
+      --zsh <($out/bin/nextonic show shell-completions zsh) \
+      --fish <($out/bin/nextonic show shell-completions fish)
   '';
 
   checkFlags = [
