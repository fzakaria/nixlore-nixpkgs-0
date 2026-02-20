From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Fri, 20 Feb 2026 14:13:10 +0000
Message-ID: <491672.rc2833392821@nixpkgs.nixlore.dev>
In-Reply-To: <491672.rc2830207644@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev> <491672.rc2830207644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#discussion_r2833392821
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

With files, I mean not linking here at all, and instead just setting the environment variable `OPENPROJECT_ATTACHMENTS__STORAGE__PATH` to by default point at `${statePath}/files`.

But I like the `/run/openproject` idea as well.

> I'm not sure what you're saying here. Could you rephrase that?

https://github.com/NixOS/nixpkgs/pull/491672/changes#diff-ac598dbc14811f08b9a0c9bc31e1a394e4ec1022c69f75e13f98c66c56f656b9R20
