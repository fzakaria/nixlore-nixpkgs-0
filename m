From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Fri, 18 Sep 2026 14:59:10 +0000
Message-ID: <495303.rc4047889272@nixpkgs.nixlore.dev>
In-Reply-To: <495303.rc3715480574@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev> <495303.rc3715480574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#discussion_r4047889272
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
> @@ -0,0 +1,127 @@
> [...]
> +      }
> +    '';
> +    type = attrsOf (
> +      submodule (
> +        { name, ... }:
> +        {
> +          options = {
> +            input = mkOption {

Maybe reserve input+output for the "contract" part, and pick an intentionally different word for the configuration of a provider.

To me something like this seems easier to follow:
```diff
         testing.hardcoded-secret."stash-password" = {
-          input = config.services.stash.passwordFile.input;
+          target = config.services.stash.passwordFile.input;
           content = "MyPassword";
         };
```
