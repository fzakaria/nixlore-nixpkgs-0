From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.6, opensearch-2: reinit at 2.19.5
Date: Fri, 22 May 2026 19:54:06 +0000
Message-ID: <508573.rc3290919897@nixpkgs.nixlore.dev>
In-Reply-To: <508573.rc3276996833@nixpkgs.nixlore.dev>
References: <508573@nixpkgs.nixlore.dev> <508573.rc3276996833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508573#discussion_r3290919897
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
> @@ -184,10 +235,21 @@ in
> [...]
>        };
> +      script = ''
> +        set -eou pipefail
> +        shopt -s inherit_errexit
> +
> +        GRAYLOG_PASSWORD_SECRET="$(<"$CREDENTIALS_DIRECTORY/passwordSecret")" \
> +        GRAYLOG_ROOT_PASSWORD_SHA2="$(<"$CREDENTIALS_DIRECTORY/rootSha2")" \
> +        ${cfg.package}/bin/graylogctl run

fixed by now
