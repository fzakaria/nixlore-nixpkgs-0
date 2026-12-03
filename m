From: "Yazeed Al Oyoun" <yazeed.aloyoun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proc-cli: install a man page for each command
Date: Thu, 03 Dec 2026 23:38:25 +0000
Message-ID: <597261.patch.f983a9ba469a@nixpkgs.nixlore.dev>
In-Reply-To: <597261@nixpkgs.nixlore.dev>
References: <597261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597261/commits/f983a9ba469a55336fdc6b7ea4e6f466456f7177
X-GitHub-Login: yazeed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/proc-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proc-cli/package.nix b/pkgs/by-name/pr/proc-cli/package.nix
index 52f61a69a331..b7987eea5d6c 100644
--- a/pkgs/by-name/pr/proc-cli/package.nix
+++ b/pkgs/by-name/pr/proc-cli/package.nix
@@ -48,8 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    $out/bin/proc manpage > proc.1
-    installManPage proc.1
+    $out/bin/proc manpage --dir man
+    installManPage man/*.1
     installShellCompletion --cmd proc \
       --bash <($out/bin/proc completions bash) \
       --zsh <($out/bin/proc completions zsh) \
