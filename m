From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Tue, 20 Oct 2026 01:42:26 +0000
Message-ID: <519608.rc4320642368@nixpkgs.nixlore.dev>
In-Reply-To: <519608.rc4318897086@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.rc4318897086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4320642368
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +  # downloads and husky prepare are skipped by design). The aliased
> +  # social-types sources import zod; guarantee resolution from grimoire's own
> +  # node_modules since the sibling has none in the sandbox.
> +  postConfigure = ''
> +    if [ ! -e ../grimoire-social/packages/social-types/node_modules/zod ]; then
> +      mkdir -p ../grimoire-social/packages/social-types/node_modules
> +      ln -s "$PWD/node_modules/zod" ../grimoire-social/packages/social-types/node_modules/zod
> +    fi

1. The `mkdir` is needed
2. For whatever reason, doing `./node_modules` or just `node_modules` doesn't work, but `$PWD/node_modules` does...

I still removed the `if`.
