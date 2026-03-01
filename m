From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/misc/nixpkgs: add documentation for nixpkgs.config.allowUnfreePackages
Date: Sun, 01 Mar 2026 10:11:40 +0000
Message-ID: <485365.rc2868762720@nixpkgs.nixlore.dev>
In-Reply-To: <485365.patch.f4f9faa5641e@nixpkgs.nixlore.dev>
References: <485365@nixpkgs.nixlore.dev> <485365.patch.f4f9faa5641e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485365#discussion_r2868762720
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -87,26 +87,31 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +  {
> +    allowUnfreePackages = [ "fence" ];
> +    allowUnfreePredicate =
> +      pkg:
> +      builtins.elem (lib.getName pkg) [
> +        "roon-server"
> +        "vscode"
> +      ];

Nit: I wouldn't call this configuration really useful and I'd refactor it to only use `allowUnfreePackages`.
What about showing an example that can "only" be achieved with `allowUnfreePredicate`?

```suggestion
    nixpkgs.config.allowUnfreePredicate =
      pkg: lib.hasPrefix "roon" (lib.getName pkg); # matches at least roon-bridge and roon-server
```
