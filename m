From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Thu, 19 Feb 2026 21:16:18 +0000
Message-ID: <491672.rc2830207644@nixpkgs.nixlore.dev>
In-Reply-To: <491672.patch.9e4b214d6bbc@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev> <491672.patch.9e4b214d6bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#discussion_r2830207644
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openproject/package.nix b/pkgs/by-name/op/openproject/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    export DATABASE_URL=nulldb://db
> +    export SECRET_KEY_BASE=1
> +
> +    bundle exec rails openproject:plugins:register_frontend assets:precompile
> +
> +    rm -r docker files frontend log nix packaging tmp
> +    ln -s ${openprojectStatePath}/tmp tmp
> +    ln -s ${openprojectStatePath}/files files

I don't like this too much. It requires a rebuild of the package for what is essentially a configuration change. It also appears to be broken in `openproject-nix`; it will always use `/tmp/openproject` and does not take the module option.

It would probably be better to use `OPENPROJECT_ATTACHMENTS__STORAGE__PATH` for the files.

For tmp, I'm not sure. We could  set PrivateTmp in the systemd and just straight up link into `/tmp` here. I'm however unsure if all the services need access to the same `tmp` directory.

In any case, I'm in favour of removing all `/tmp/openproject` defaults for the `statePath`
