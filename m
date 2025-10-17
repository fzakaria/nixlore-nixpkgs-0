From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/eval/compare/maintainers: first-class by-name support
Date: Fri, 17 Oct 2025 13:53:29 +0000
Message-ID: <452566.rc2440109628@nixpkgs.nixlore.dev>
In-Reply-To: <452566.patch.f33892fcc984@nixpkgs.nixlore.dev>
References: <452566@nixpkgs.nixlore.dev> <452566.patch.f33892fcc984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452566#discussion_r2440109628
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -39,24 +34,19 @@ let
> [...]
> -    (lib.lists.unique (
> -      map (pos: lib.strings.removePrefix (toString ../..) pos.file) (
> -        builtins.filter (x: x != null) [
> +    (lib.unique (
> +      map (pos: lib.removePrefix (toString ../..) pos.file) (
> +        lib.filter (x: x != null) [
>            ((drv.meta or { }).maintainersPosition or null)
>            ((drv.meta or { }).teamsPosition or null)

This can also be simplified (redundant `or` fallbacks):

```suggestion
          (drv.meta.maintainersPosition or null)
          (drv.meta.teamsPosition or null)
```
