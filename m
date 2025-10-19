From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comodoro
Date: Sun, 19 Oct 2025 16:18:35 +0000
Message-ID: <453556.patch.78cc11c666b7@nixpkgs.nixlore.dev>
In-Reply-To: <453556@nixpkgs.nixlore.dev>
References: <453556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453556/commits/78cc11c666b7c9aeab0b82320c3c3c815c920f03
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comodoro/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
index 55b24003958f..8e7a06c85ca8 100644
--- a/pkgs/by-name/co/comodoro/package.nix
+++ b/pkgs/by-name/co/comodoro/package.nix
@@ -7,30 +7,33 @@
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   withTcp ? true,
+  clang_20,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "comodoro";
-  version = "0.0.10";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "soywod";
     repo = "comodoro";
     rev = "v${version}";
-    hash = "sha256-Y9SuxqI8wvoF0+X6CLNDlSFCwlSU8R73NYF/LjACP18=";
+    hash = "sha256-FnNNJ6WHR8KCsW+1hPIYddxQlUvpPc+SRbaxAcdVEUk=";
   };
 
-  cargoHash = "sha256-HzutYDphJdhNJ/jwyA5KVYr6fIutf73rYzKxrzVki9k=";
+  cargoHash = "sha256-2Drty/dj9HCG86rPt4RgexU83vKMnGFETbOT11Puy/0=";
 
-  nativeBuildInputs = lib.optional (installManPages || installShellCompletions) installShellFiles;
+  nativeBuildInputs =
+    lib.optional (installManPages || installShellCompletions) installShellFiles
+    ++ lib.optional stdenv.isDarwin [ clang_20 ];
 
-  buildNoDefaultFeatures = true;
+  # Enable upstream default features to include hooks.
+  buildNoDefaultFeatures = false;
   buildFeatures = lib.optional withTcp "tcp";
 
   postInstall =
     lib.optionalString installManPages ''
       mkdir -p $out/man
-      $out/bin/comodoro man $out/man
+      $out/bin/comodoro manual $out/man
       installManPage $out/man/*
     ''
     + lib.optionalString installShellCompletions ''
