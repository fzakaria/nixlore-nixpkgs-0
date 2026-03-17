From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: 1.0.4 update broke the app entirely
Date: Tue, 17 Mar 2026 13:53:52 +0000
Message-ID: <500198.c4075139038@nixpkgs.nixlore.dev>
In-Reply-To: <500198@nixpkgs.nixlore.dev>
References: <500198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500198#issuecomment-4075139038
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Workaround
> 
>     (github-copilot-cli.overrideAttrs (oldAttrs: {
>       postInstall = ''
>       '';
>     }))

This does not work for me:
```diff
diff --git a/modules/github-copilot-cli.nix b/modules/github-copilot-cli.nix
index 549d939..ee35546 100644
--- a/modules/github-copilot-cli.nix
+++ b/modules/github-copilot-cli.nix
@@ -1,15 +1,15 @@
 { lib, ... }@flake-parts:
 {
   nixpkgs.allowedUnfreePackages = [ "github-copilot-cli" ];
   nixpkgs.overlays = [
     (_: prev: {
       github-copilot-cli = prev.github-copilot-cli.overrideAttrs (old: {
-        postInstall = (old.postInstall or "") + ''
+        postInstall = ''
           wrapProgram $out/bin/copilot \
             --suffix PATH : ${prev.bash}/bin
         '';
       });
     })
   ];
   flake.modules = lib.mkMerge [
     (flake-parts.config.x10.lib.addPackagesToAll "base" (pkgs: [ pkgs.github-copilot-cli ]))
```
