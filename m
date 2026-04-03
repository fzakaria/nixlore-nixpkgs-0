From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.neovim: disable python3 and ruby providers by default
Date: Fri, 03 Apr 2026 17:00:57 +0000
Message-ID: <506332.rc3033594873@nixpkgs.nixlore.dev>
In-Reply-To: <506332.patch.20b7d35ead9f@nixpkgs.nixlore.dev>
References: <506332@nixpkgs.nixlore.dev> <506332.patch.20b7d35ead9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506332#discussion_r3033594873
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -51,13 +51,13 @@ in
> [...]
>      };
>  
>      withPython3 = lib.mkOption {
>        type = lib.types.bool;
> -      default = true;
> +      default = false;
>        description = "Enable Python 3 provider.";
>      };

suggestion: Now that they default to `false`, we could use `lib.mkEnableOption`:

```nix
withRuby = lib.mkEnableOption "Ruby provider";

withPython3 = lib.mkEnableOption "Python 3 provider";
```
