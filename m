From: "Sander Mirck" <sandermirck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comodoro: 0.0.10 -> 0.1.2
Date: Sun, 19 Oct 2025 14:25:16 +0000
Message-ID: <453548.patch.92e86ee7c2ea@nixpkgs.nixlore.dev>
In-Reply-To: <453548@nixpkgs.nixlore.dev>
References: <453548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453548/commits/92e86ee7c2eaa627f0bb7f1b9de943b4f34c7b73
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comodoro/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
index 55b24003958f..f32a6c1e923f 100644
--- a/pkgs/by-name/co/comodoro/package.nix
+++ b/pkgs/by-name/co/comodoro/package.nix
@@ -11,26 +11,27 @@
 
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
 
   nativeBuildInputs = lib.optional (installManPages || installShellCompletions) installShellFiles;
 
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
@@ -47,5 +48,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ soywod ];
     mainProgram = "comodoro";
+    platforms = lib.platforms.linux;
   };
 }
