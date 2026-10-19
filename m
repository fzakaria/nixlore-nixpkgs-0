From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Mon, 19 Oct 2026 21:09:24 +0000
Message-ID: <519608.rc4318897086@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4318897086
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ln -s ./node_modules/zod ../grimoire-social/packages/social-types/node_modules/zod
```
