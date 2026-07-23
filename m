From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 17:11:40 +0000
Message-ID: <544859.rc3640000580@nixpkgs.nixlore.dev>
In-Reply-To: <544859.patch.f696eba92a91@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.patch.f696eba92a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3640000580
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -498,23 +551,13 @@ in
> [...]
> -                fi
> -
> -              echo ${cfg.package.version} > "$versionFile"
> -            fi
> +              # mirror upstream's init-search-index service
> +              # `--if-needed` makes this a fast no-op if the index is up-to-date,
> +              # and automatically migrates when needed (e.g. with v2 -> v3 swapping from Whoosh to Tantivy)
> +              ${cfg.package}/bin/paperless-ngx document_index reindex --if-needed --no-progress-bar

```suggestion
              ${lib.getExe cfg.package} document_index reindex --if-needed --no-progress-bar
```
