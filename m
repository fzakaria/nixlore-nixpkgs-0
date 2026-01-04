From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitra: create mitra shell completions for bash/fish/zsh
Date: Sun, 04 Jan 2026 03:38:45 +0000
Message-ID: <476632.c3707589238@nixpkgs.nixlore.dev>
In-Reply-To: <476632@nixpkgs.nixlore.dev>
References: <476632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476632#issuecomment-3707589238
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks cross-compilation - see https://nixos.org/manual/nixpkgs/stable/#installshellfiles-installshellcompletion-exampleusage-guarded .
```diff
diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
index 9329490c9f9f..a4445000edbd 100644
--- a/pkgs/by-name/mi/mitra/package.nix
+++ b/pkgs/by-name/mi/mitra/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitea,
   installShellFiles,
@@ -35,7 +36,7 @@ rustPlatform.buildRustPackage rec {
     installShellFiles
   ];

-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd mitra \
       --bash <($out/bin/mitra completion --shell bash) \
       --fish <($out/bin/mitra completion --shell fish) \
```
I changed package.nix as this diff. Is this OK?
