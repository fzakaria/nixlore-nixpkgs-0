From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Wed, 03 Jun 2026 08:42:49 +0000
Message-ID: <508844.rc3347079332@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3347079332
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,411 @@
> [...]
> +    set +a
> +
> +    pushd "${cfg.dataDir}"
> +    sudo=exec
> +    if [[ "$USER" != ${cfg.user} ]]; then
> +      ${
> +        if config.security.sudo.enable then
> +          "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -E'"

It's probably wise to do some lib.escapeShellArg on all these cfg.user and cfg.dataDir rather than manual quoting. Here's how I'd rewrite this since I see a shell script concatenated together with variables involving sudo and some weird quoting and get nervous.
```
''
    set -a
    ${lib.toShellVars cfg.settings}
    ${lib.optionalString (
      cfg.database.passwordFile != null
    ) ''INVENTREE_DB_PASSWORD="$(<${lib.escapeShellArg cfg.database.passwordFile})"''}
    set +a

    pushd ${lib.escapeShellArg cfg.dataDir}
    expectedUser=${lib.escapeShellArg cfg.user}
    sudo=()
    if [[ "$USER" != "$expectedUser" ]]; then
      ${
        if config.security.sudo.enable then
          ''sudo+=(${config.security.wrapperDir}/sudo -u "$expectedUser" -E)''
        else
          ''printf 'Aborting, inventree-manage must be run as user %s\n!' "$expectedUser" >&2; exit 2''
      }
    fi
    exec "''${sudo[@]}" ${cfg.package}/bin/inventree "$@"
''
```
