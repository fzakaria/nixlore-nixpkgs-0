From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/scripts/check-hydra-by-maintainer: cleanup
Date: Fri, 17 Oct 2025 21:58:59 +0000
Message-ID: <452553.rc2441358527@nixpkgs.nixlore.dev>
In-Reply-To: <452553.patch.ee6a0a11eabc@nixpkgs.nixlore.dev>
References: <452553@nixpkgs.nixlore.dev> <452553.patch.ee6a0a11eabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452553#discussion_r2441358527
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
> @@ -53,14 +57,21 @@ pkgs.stdenvNoCC.mkDerivation {
> [...]
>    '';
>    shellHook =
>      let
> -      command = "hydra-check ${lib.escapeShellArgs packages}";
> +      # trying to only add spaces as necessary for optional args
> +      # with optStr don't need spaces between nix templating
> +      optStr = cond: string: lib.optionalString cond "${string} ";
> +      command = "hydra-check ${optStr short "--short"}${optStr (extra != "") extra}${lib.escapeShellArgs packages}";

This might be clearer as a list -> string transformation like so.

```suggestion
args = ["hydra-check"] ++ (lib.optional short "--short") ++ (map lib.escapeShellArg packages);
command = lib.concatStringsSep " " args;
```
