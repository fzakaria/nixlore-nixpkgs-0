From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 15:29:30 +0000
Message-ID: <503858.rc3001672187@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3000659430@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3000659430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3001672187
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -352,7 +352,136 @@ let
> [...]
> +              relevant = {
> +                secret = {
> +                  _secret = "/path/to/secret";
> +                };
> +              };
> +            }
> +          ];
> +        } "/path/to/output.json"

Yes I really just copied the existing function arguments and added the generator in front. It made the more sense from a currying perspective, especially if you look at the implementation for `genJqSecretsReplacement` now:

```nix
genJqSecretsReplacement = genSecretsReplacement toJSON;
```
