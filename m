From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vscode: init
Date: Thu, 17 Jul 2025 14:56:36 +0000
Message-ID: <425996.rc2213586806@nixpkgs.nixlore.dev>
In-Reply-To: <425996.patch.93e74db1da84@nixpkgs.nixlore.dev>
References: <425996@nixpkgs.nixlore.dev> <425996.patch.93e74db1da84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425996#discussion_r2213586806
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
> @@ -0,0 +1,61 @@
> [...]
> +    defaultEditor = lib.mkEnableOption "" // {
> +      description = ''
> +        When enabled, configures Vscode to be the default editor
> +        using the EDITOR environment variable.
> +      '';
> +    };
> +
> +    package = lib.mkPackageOption pkgs "vscode" { };

```suggestion
    package = lib.mkPackageOption pkgs "VSCode" {
      default = pkgs.vscode;
      extraDescription = "The final package will be customized with extensions from {option}`programs.vscode.extensions`";
    };
```
I think this should make it match casing in the documentation (not entirely sure). I also foresee users passing in `vscode-with-extensions` here without paying too much attention (I've done that myself before for some other modules not noticing there were options for them) so this extra description might be helpful
