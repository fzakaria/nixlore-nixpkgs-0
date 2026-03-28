From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo: no IFD
Date: Sat, 28 Mar 2026 20:59:26 +0000
Message-ID: <502944.rc3005319308@nixpkgs.nixlore.dev>
In-Reply-To: <502944.patch.5e2fa65c2daa@nixpkgs.nixlore.dev>
References: <502944@nixpkgs.nixlore.dev> <502944.patch.5e2fa65c2daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502944#discussion_r3005319308
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -392,8 +385,19 @@ in
> [...]
> +        ipfs --offline config show | ${lib.getExe pkgs.jq} '{ Identity, Pinning, }' |
> +
> +          # Now we deep-merge all configuration sources (later data wins):
> +          # 1. the default configuration
> +          # 2. the user-provided configuration
> +          # 3. the dynamic keys from the existing configuration
> +          ${lib.getExe pkgs.jq} -s 'reduce .[] as $config ({}; . * $config)' \
> +            ${rawDefaultConfig} \

```suggestion
            ${defaultConfig} \
```
