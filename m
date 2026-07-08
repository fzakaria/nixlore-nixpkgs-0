From: "OliMoli" <olimoli@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayshot: add shell completions
Date: Wed, 08 Jul 2026 20:48:18 +0000
Message-ID: <539714.patch.7de9bafb301a@nixpkgs.nixlore.dev>
In-Reply-To: <539714@nixpkgs.nixlore.dev>
References: <539714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539714/commits/7de9bafb301aeca5aff1791217117ceedef15e19
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayshot/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index eaadd5ddfad3..e52d7b41b7e7 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -3,10 +3,12 @@
   libgbm,
   libjxl,
   libGL,
+  stdenv,
   fetchFromGitHub,
   nix-update-script,
   pango,
   pkg-config,
+  installShellFiles,
   rustPlatform,
   wayland,
 }:
@@ -20,7 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rev = "v${finalAttrs.version}";
     hash = "sha256-sbY3h3FoWxDmxSng9YvYpt3kyasVJGsykYC/7tblFn8=";
   };
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
   buildInputs = [
     pango
     libgbm
@@ -30,6 +35,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   cargoHash = "sha256-J7ZKWx258bBCNBd061aCeKgTdcWMUF4yzAiIa9l8ZRA=";
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd wayshot \
+      --bash <($out/bin/wayshot --completions bash) \
+      --fish <($out/bin/wayshot --completions fish) \
+      --zsh <($out/bin/wayshot --completions zsh)
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
