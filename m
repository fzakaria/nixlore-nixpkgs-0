From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashunit: 0.26.0 -> 0.36.0
Date: Thu, 28 May 2026 11:32:09 +0000
Message-ID: <525151.rc3317440716@nixpkgs.nixlore.dev>
In-Reply-To: <525151.rc3317071641@nixpkgs.nixlore.dev>
References: <525151@nixpkgs.nixlore.dev> <525151.rc3317071641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525151#discussion_r3317440716
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashunit/package.nix b/pkgs/by-name/ba/bashunit/package.nix
> @@ -61,7 +72,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    '';
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
> -  doInstallCheck = true;
> +  # TODO: Investigate why this is no longer working.
> +  # It happened in 0.34.1 (https://github.com/TypedDevs/bashunit/compare/0.34.0...0.34.1)
> +  doInstallCheck = false;

https://github.com/NixOS/nixpkgs/blob/c581fce6ed7c0df3e20c641d320d21d87776d21f/pkgs/by-name/ve/versionCheckHook/hook.sh#L65 uses versionCheckKeepEnvironment

running `strace -f env --chdir=/ --argv0="bashunit" --ignore-environment /nix/store/pavvl8n4hhzy55awq36g186c0x4davr9-bashunit-0.36.0/bin/bashunit --version` shows `newfstatat(AT_FDCWD, "/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/grep", 0x7fffd4919fc0, 0) = -1 ENOENT (No such file or directory)` and `newfstatat(AT_FDCWD, "/nix/store/91d9n98grpqj93576zl27bd5x0khcsvv-which-2.23/bin/grep", 0x7fffd4919fc0, 0) = -1 ENOENT (No such file or directory)` thus why PATH for grep

and running `env --chdir=/ --argv0="bashunit" --ignore-environment PATH=$PATH /nix/store/pavvl8n4hhzy55awq36g186c0x4davr9-bashunit-0.36.0/bin/bashunit --version` after having grep installed shows `/nix/store/pavvl8n4hhzy55awq36g186c0x4davr9-bashunit-0.36.0/bin/.bashunit-wrapped: line 9326: HOME: unbound variable`
