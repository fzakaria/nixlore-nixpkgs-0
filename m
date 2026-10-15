From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] command-not-found: init package
Date: Thu, 15 Oct 2026 20:38:05 +0000
Message-ID: <574536.rc4288030266@nixpkgs.nixlore.dev>
In-Reply-To: <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev> <574536.patch.0d86b7ea3a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536#discussion_r4288030266
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -68,23 +61,23 @@ in
>    config = lib.mkIf cfg.enable {
>      programs.bash.interactiveShellInit = ''
>        command_not_found_handle() {
> -        '${commandNotFound}/bin/command-not-found' "$@"
> +        '${cfg.package}/bin/command-not-found' "$@"

```suggestion
        '${lib.getExe cfg.package}' "$@"
```
