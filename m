From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpactor: use supplied php package for runtime basis (add enabled extension)
Date: Wed, 23 Jul 2025 08:03:33 +0000
Message-ID: <427672.rc2224746125@nixpkgs.nixlore.dev>
In-Reply-To: <427672.patch.03e6d9f7a00e@nixpkgs.nixlore.dev>
References: <427672@nixpkgs.nixlore.dev> <427672.patch.03e6d9f7a00e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427672#discussion_r2224746125
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
> @@ -3,6 +3,14 @@
>    fetchFromGitHub,
>    installShellFiles,
>    php,
> +  phpRuntime ? php.withExtensions (
> +    { all, ... }:
> +    with all;
> +    [

In my POV, it is more user friendly to append the extensions instead of hard-specify them:

```
{ all, enabled, ... }:
with all;
enabled ++ [
# ...
```

If the above actually works (the passed PHP's extensions getting appended with hard-coded extensions), we may not need another `phpRuntime` parameter. Then just use `php` all together.

What do you all think?
