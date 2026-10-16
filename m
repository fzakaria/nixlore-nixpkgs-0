From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Fri, 16 Oct 2026 21:46:32 +0000
Message-ID: <574536.rc4299662457@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4299662457
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -68,23 +61,23 @@ in
> [...]
>        }
>      '';
>  
>      # NOTE: Fish by itself checks for nixos command-not-found, let's instead makes it explicit.
>      programs.fish.interactiveShellInit = ''
>        function fish_command_not_found
> -         "${commandNotFound}/bin/command-not-found" $argv
> +         "${lib.getExe cfg.package}/bin/command-not-found" $argv


```suggestion
         "${lib.getExe cfg.package}" $argv
```
`lib.getExe` already adds the `/bin/<...>`.
