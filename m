From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kraft: install shell completions and man pages
Date: Sun, 26 Oct 2025 09:18:33 +0000
Message-ID: <455762.patch.fdb4505c14f3@nixpkgs.nixlore.dev>
In-Reply-To: <455762@nixpkgs.nixlore.dev>
References: <455762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455762/commits/fdb4505c14f3bc392e92a74c503823a284712afc
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kraft/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/kraft/package.nix b/pkgs/by-name/kr/kraft/package.nix
index c7880f500a8a..c1407861969f 100644
--- a/pkgs/by-name/kr/kraft/package.nix
+++ b/pkgs/by-name/kr/kraft/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
   pkg-config,
   btrfs-progs,
   gpgme,
@@ -22,6 +24,8 @@ buildGoModule rec {
 
   nativeBuildInputs = [
     pkg-config
+    installShellFiles
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -39,7 +43,21 @@ buildGoModule rec {
     "-X kraftkit.sh/internal/version.version=${version}"
   ];
 
-  subPackages = [ "cmd/kraft" ];
+  subPackages = [
+    "cmd/kraft"
+  ]
+  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ "tools/genman" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/genman generate ./docs/man/
+    rm $out/bin/genman
+    installManPage ./docs/man/*
+
+    installShellCompletion --cmd kraft \
+      --bash <($out/bin/kraft completion bash) \
+      --fish <($out/bin/kraft completion fish) \
+      --zsh <($out/bin/kraft completion zsh)
+  '';
 
   passthru = {
     updateScript = nix-update-script {
