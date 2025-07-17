From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.4.0 -> 0.7.0
Date: Thu, 17 Jul 2025 09:19:34 +0000
Message-ID: <425917.rc2212810549@nixpkgs.nixlore.dev>
In-Reply-To: <425917.patch.254c81f7b143@nixpkgs.nixlore.dev>
References: <425917@nixpkgs.nixlore.dev> <425917.patch.254c81f7b143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425917#discussion_r2212810549
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -1,42 +1,55 @@
> [...]
>    checkFlags = [
>      "--skip=keeps_previous_response_id_between_tasks" # Requires network access
>      "--skip=retries_on_early_close" # Requires network access
>    ];
>  
> -  doInstallCheck = true;
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

```suggestion
  postInstall = lib.optionalString installShellCompletions ''
```
