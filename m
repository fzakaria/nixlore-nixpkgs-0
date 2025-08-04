From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 17:35:37 +0000
Message-ID: <426493.rc2252188223@nixpkgs.nixlore.dev>
In-Reply-To: <426493.rc2247065725@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.rc2247065725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2252188223
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,171 @@
> [...]
> +            clientId = mkOption {
> +              type = types.str;
> +              description = "OAuth client ID";
> +            };
> +
> +            lifetime = mkOption {
> +              type = types.str;
> +              default = "24h";

That's pretty cool - I changed it to `type.enum` and did a quick test - pretty awesome: 

```
       error: A definition for option `virtualisation.vmVariant.services.opkssh.providers.google.lifetime' is not of type `one of "12h", "24h", "48h", "1week", "oidc", "oidc-refreshed"'. Definition values:
       - In `/nix/store/x563fr8q7kmz9z4dq4gvw71sagc35jyv-source/flake.nix': "25h"
```
