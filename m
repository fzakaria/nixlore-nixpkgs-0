From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycli: 1.44.2 -> 2.20.0
Date: Mon, 21 Sep 2026 13:43:11 +0000
Message-ID: <522107.rc4062692271@nixpkgs.nixlore.dev>
In-Reply-To: <522107.patch.9021890b0428@nixpkgs.nixlore.dev>
References: <522107@nixpkgs.nixlore.dev> <522107.patch.9021890b0428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522107#discussion_r4062692271
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
> @@ -7,20 +7,31 @@
> [...]
>    };
>  
>    pythonRelaxDeps = [
> -    "sqlglot" # https://github.com/dbcli/mycli/issues/1696
> +    "pygments"
> +    "pymysql"
> +    "wcwidth"
> +    "sqlglot" # nixpkgs sqlglot is at 28.x, mycli requires ~=30.17

This is asking for commentrot. There's no way this gets updated when nixpkgs moves off of sqlglot 28.x, yes?

There are ways we could rephrase this that wouldn't be as commentrot prone (such as "at time of writing..." or "remove once nixpkgs has sqlglot ~30.17", but shouldn't all the other relaxed dependencies receive the same treatment? I suggest removing the comment entirely.
