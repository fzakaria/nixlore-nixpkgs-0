From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.6, opensearch-2: reinit at 2.19.5
Date: Wed, 20 May 2026 20:33:41 +0000
Message-ID: <508573.rc3276996833@nixpkgs.nixlore.dev>
In-Reply-To: <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
References: <508573@nixpkgs.nixlore.dev> <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508573#discussion_r3276996833
X-GitHub-Login: mweinelt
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

The NixOS test fails:
```
systemd[1]: Started Graylog Server.
graylog-start[1471]: /nix/store/wh11zccv5mwnq4zg22mm794h52610613-graylog_7.0-7.0.6/bin/graylogctl: line 2: =${-''}: bad substitution
systemd[1]: graylog.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: graylog.service: Failed with result 'exit-code'.
```

The culprit is the graylogctl wrapper:

```
#! /nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash -e
export =${-''}
exec -a "$0" "/nix/store/wh11zccv5mwnq4zg22mm794h52610613-graylog_7.0-7.0.6/bin/.graylogctl-wrapped"  "$@" 
```
