From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Fri, 20 Feb 2026 00:12:33 +0000
Message-ID: <491672.rc2830752635@nixpkgs.nixlore.dev>
In-Reply-To: <491672.rc2830207644@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev> <491672.rc2830207644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#discussion_r2830752635
X-GitHub-Login: bendlas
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

Just to be clear what you're saying here: You're not saying that openproject has made these configurable, so that `$out/tmp` and `$out/files` aren't still hardcoded, but you're proposing the target of the softlinks should be changed?

I'm buying the argument with the config change, however, wouldn't `OPENPROJECT_ATTACHMENTS__STORAGE__PATH` have the same problem?

How about we link these folders to `/run/openproject/{tmp,files}` and set up a second level of softlinks in there? That would avoid the rebuild on config change ...

> In any case, I'm in favour of removing all `/tmp/openproject` defaults for the `statePath`

I'm not sure what you're saying here. Could you rephrase that?
