From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell, nushellPlugins: 0.109.1 -> 0.110.0, move from `pkgs/shells` to `pkgs/by-name`
Date: Thu, 29 Jan 2026 15:36:22 +0000
Message-ID: <482961.rc2742260439@nixpkgs.nixlore.dev>
In-Reply-To: <482961@nixpkgs.nixlore.dev>
References: <482961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482961#discussion_r2742260439
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/migrate-nushell-plugins.nu b/migrate-nushell-plugins.nu
> @@ -0,0 +1,38 @@
> [...]
> +# Base paths
> +let old_base = "pkgs/by-name/nu/nushellPlugins/"
> +let new_base = "pkgs/by-name/nu"
> +
> +# Get all plugin files automatically
> +let plugins = (
> +    ls $old_base
> +    | where type == file and name =~ '\.nix$' and name != "default.nix"

Given you're already doing path parse you might as well use it for regex-less filtering
```
where type == file
| get name
| path parse
| where extension == nix and stem != default
| get stem
```
