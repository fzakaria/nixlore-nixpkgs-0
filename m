From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo: no IFD
Date: Sat, 28 Mar 2026 21:03:24 +0000
Message-ID: <502944.rc3005323028@nixpkgs.nixlore.dev>
In-Reply-To: <502944.patch.5e2fa65c2daa@nixpkgs.nixlore.dev>
References: <502944@nixpkgs.nixlore.dev> <502944.patch.5e2fa65c2daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502944#discussion_r3005323028
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -392,8 +385,19 @@ in
>        ''
>        + ''
>          fi
> -        ipfs --offline config show |
> -          ${pkgs.jq}/bin/jq -s '.[0].Pinning as $Pinning | .[0].Identity as $Identity | .[1] + {$Identity,$Pinning}' - '${configFile}' |
> +
> +        # We need the Identity and Pinning configuration from the current settings.
> +        ipfs --offline config show | ${lib.getExe pkgs.jq} '{ Identity, Pinning, }' |

```suggestion
        ipfs --offline config show |
          ${lib.getExe pkgs.jq} '{ Identity, Pinning, }' |
```
