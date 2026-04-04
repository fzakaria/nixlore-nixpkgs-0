From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-auth: use installShellFiles for PowerShell completion
Date: Sat, 04 Apr 2026 05:05:13 +0000
Message-ID: <506501.patch.1b05e40be131@nixpkgs.nixlore.dev>
In-Reply-To: <506501@nixpkgs.nixlore.dev>
References: <506501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506501/commits/1b05e40be1316af1b1b3485add8a36bc32c170c4
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-auth/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-auth/package.nix b/pkgs/by-name/ni/nix-auth/package.nix
index 662cf1af7649..6d929743e404 100644
--- a/pkgs/by-name/ni/nix-auth/package.nix
+++ b/pkgs/by-name/ni/nix-auth/package.nix
@@ -36,10 +36,8 @@ buildGoModule (finalAttrs: {
     installShellCompletion --cmd nix-auth \
       --bash <($out/bin/nix-auth completion bash) \
       --fish <($out/bin/nix-auth completion fish) \
+      --powershell <($out/bin/nix-auth completion powershell) \
       --zsh <($out/bin/nix-auth completion zsh)
-
-    mkdir -p $out/share/powershell
-    $out/bin/nix-auth completion powershell > $out/share/powershell/nix-auth.Completion.ps1
   '';
 
   doInstallCheck = true;
