From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dioxionary: fix build with system libgit2 and sqlite
Date: Tue, 10 Nov 2026 20:23:55 +0000
Message-ID: <586368.patch.63af89293cb1@nixpkgs.nixlore.dev>
In-Reply-To: <586368@nixpkgs.nixlore.dev>
References: <586368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586368/commits/63af89293cb1270a8e953ca57c32cba7fb411003
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dioxionary/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dioxionary/package.nix b/pkgs/by-name/di/dioxionary/package.nix
index 326bb7b49d2e..5b9db1dcde22 100644
--- a/pkgs/by-name/di/dioxionary/package.nix
+++ b/pkgs/by-name/di/dioxionary/package.nix
@@ -3,7 +3,9 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  libgit2,
   openssl,
+  sqlite,
   stdenv,
   installShellFiles,
   nix-update-script,
@@ -27,7 +29,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     installShellFiles
   ];
-  buildInputs = [ openssl.dev ];
+  buildInputs = [
+    libgit2
+    openssl.dev
+    sqlite
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd dioxionary \
