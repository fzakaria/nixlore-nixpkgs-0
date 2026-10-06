From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procs: install man page
Date: Tue, 06 Oct 2026 05:18:08 +0000
Message-ID: <570762.patch.dece2ea01d21@nixpkgs.nixlore.dev>
In-Reply-To: <570762@nixpkgs.nixlore.dev>
References: <570762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570762/commits/dece2ea01d21344c58c66d188d230b2fd9c3adba
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/procs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/procs/package.nix b/pkgs/by-name/pr/procs/package.nix
index 8ce2bd6ea6dd..1df8e32051dd 100644
--- a/pkgs/by-name/pr/procs/package.nix
+++ b/pkgs/by-name/pr/procs/package.nix
@@ -31,6 +31,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ${stdenv.hostPlatform.emulator buildPackages} $out/bin/procs --gen-completion $shell
     done
     installShellCompletion procs.{bash,fish} --zsh _procs
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/procs --gen-man-page > procs.1
+    installManPage procs.1
   '';
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
