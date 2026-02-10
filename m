From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atac: install shell completions & manual page
Date: Tue, 10 Feb 2026 00:46:15 +0000
Message-ID: <488908.patch.e3cea9cb48ad@nixpkgs.nixlore.dev>
In-Reply-To: <488908@nixpkgs.nixlore.dev>
References: <488908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488908/commits/e3cea9cb48adeba546565933b3ef9cfa6a4e9b77
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atac/package.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atac/package.nix b/pkgs/by-name/at/atac/package.nix
index eda0302d12bf..43958d971737 100644
--- a/pkgs/by-name/at/atac/package.nix
+++ b/pkgs/by-name/at/atac/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   pkg-config,
   oniguruma,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "atac";
@@ -18,7 +20,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-lJO9riP/3FRrQ/gkKQCghfkNn1ePS+p6FtMcJTIJxZY=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+    pkg-config
+  ];
 
   buildInputs = [ oniguruma ];
 
@@ -26,6 +32,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     RUSTONIG_SYSTEM_LIBONIG = true;
   };
 
+  postInstall = ''
+    $out/bin/atac completions bash
+    $out/bin/atac completions fish
+    $out/bin/atac completions zsh
+    installShellCompletion --cmd atac \
+      --bash atac.bash \
+      --fish atac.fish \
+      --zsh _atac
+
+    mkdir -p $out/share/powershell
+    $out/bin/atac completions powershell $out/share/powershell
+
+    $out/bin/atac man
+    installManPage atac.1
+  '';
+
   meta = {
     description = "Simple API client (postman like) in your terminal";
     homepage = "https://github.com/Julien-cpsn/ATAC";
