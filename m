From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell, nushellPlugins: 0.109.1 -> 0.110.0, move from `pkgs/shells` to `pkgs/by-name`
Date: Thu, 29 Jan 2026 15:37:05 +0000
Message-ID: <482961.rc2742263709@nixpkgs.nixlore.dev>
In-Reply-To: <482961@nixpkgs.nixlore.dev>
References: <482961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482961#discussion_r2742263709
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/migrate-nushell-plugins.nu b/migrate-nushell-plugins.nu
> @@ -0,0 +1,38 @@
> [...]
> +    ls $old_base
> +    | where type == file and name =~ '\.nix$' and name != "default.nix"
> +    | get name
> +    | path parse
> +    | get stem
> +)
> +
> +print $"Found ($plugins | length) plugins to migrate:"

There is an `std/log` module available for this
