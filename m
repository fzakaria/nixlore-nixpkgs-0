From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oha: Install shell completions
Date: Sat, 11 Jul 2026 11:32:13 +0000
Message-ID: <540718.patch.5330277dce2f@nixpkgs.nixlore.dev>
In-Reply-To: <540718@nixpkgs.nixlore.dev>
References: <540718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540718/commits/5330277dce2f10166030c11ec6166911cf962f7b
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oha/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oh/oha/package.nix b/pkgs/by-name/oh/oha/package.nix
index 3f884b8d6b21..33b7d35d2ef6 100644
--- a/pkgs/by-name/oh/oha/package.nix
+++ b/pkgs/by-name/oh/oha/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   stdenv,
   cacert,
+  installShellFiles,
   libredirect,
   pkg-config,
   openssl,
@@ -29,7 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
   };
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
   ];
 
@@ -54,6 +58,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_proxy"
   ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash fish zsh; do
+      installShellCompletion --cmd oha --$shell <($out/bin/oha --completions $shell)
+    done
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
