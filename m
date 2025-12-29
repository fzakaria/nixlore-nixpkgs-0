From: "imran-iq" <imran-iq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stash: Fix default auth config + add tests
Date: Mon, 29 Dec 2025 01:54:51 +0000
Message-ID: <474937.rc2650059995@nixpkgs.nixlore.dev>
In-Reply-To: <474937.patch.f73bc30f22b3@nixpkgs.nixlore.dev>
References: <474937@nixpkgs.nixlore.dev> <474937.patch.f73bc30f22b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474937#discussion_r2650059995
X-GitHub-Login: imran-iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -514,7 +514,7 @@ in
>                install -d ${cfg.settings.generated}
>                if [[ -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
>                  env \
> -                  password=$(< ${cfg.passwordFile}) \
> +                  ${optionalString (cfg.passwordFile != null) "password=$(< ${cfg.passwordFile}) \\"}

This should be safe for the section lower as `strenv` returns an empty string when the env is not defined

```
❯ yq --null-input '.a = strenv(env_dne)'
a: ""
```
