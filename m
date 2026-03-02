From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/misc/nixpkgs: add documentation for nixpkgs.config.allowUnfreePackages
Date: Mon, 02 Mar 2026 22:11:38 +0000
Message-ID: <485365.rc2874920929@nixpkgs.nixlore.dev>
In-Reply-To: <485365.patch.f4f9faa5641e@nixpkgs.nixlore.dev>
References: <485365@nixpkgs.nixlore.dev> <485365.patch.f4f9faa5641e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485365#discussion_r2874920929
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -89,24 +89,39 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
>      {
> -      allowUnfreePredicate =
> -        pkg:
> -        builtins.elem (lib.getName pkg) [
> -          "roon-server"
> -          "vscode"
> -        ];
> +      nixpkgs.config.allowUnfreePredicate = pkg: lib.hasPrefix "roon" (lib.getName pkg);

The doc chapter talks about `~/.config/nixpkgs/config.nix` where you set `allowUnfreePredicate`/`allowUnfreePackages`.
Only in a NixOS config you'd set `nixpkgs.config.allowUnfreePredicate`/`nixpkgs.config.allowUnfreePackages`.
```suggestion
      allowUnfreePredicate = pkg: lib.hasPrefix "roon" (lib.getName pkg);
```

Sorry about this problem in my last suggestion, I just noticed it next to the above line that didn't have `nixpkgs.config.`.
