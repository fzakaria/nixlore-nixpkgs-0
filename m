From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pretalx: run pretalx-manage migrate on plugin changes and upgrades
Date: Wed, 08 Oct 2025 23:17:12 +0000
Message-ID: <450102.rc2415218683@nixpkgs.nixlore.dev>
In-Reply-To: <450102.patch.ad9e817cc22e@nixpkgs.nixlore.dev>
References: <450102@nixpkgs.nixlore.dev> <450102.patch.ad9e817cc22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450102#discussion_r2415218683
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -439,16 +439,22 @@ in
> [...]
> +                [ "pretalx-${cfg.package.version}" ] ++ map (plugin: "${plugin.pname}-${plugin.version}") cfg.plugins
> +              );
> +            in
> +            ''
> +              versionFile="${cfg.settings.filesystem.data}/.version"
> +              version="$(cat "$versionFile" 2>/dev/null || echo 0)"
> +
> +              if [[ $version != ${versionString} ]]; then

```suggestion
              if [[ "$version" != "${versionString}" ]]; then
```

Probably requires quoting here now.
