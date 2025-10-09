From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Thu, 09 Oct 2025 12:55:20 +0000
Message-ID: <446033.rc2416704879@nixpkgs.nixlore.dev>
In-Reply-To: <446033.rc2415556217@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev> <446033.rc2415556217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#discussion_r2416704879
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tsidp.nix b/nixos/modules/services/security/tsidp.nix
> @@ -0,0 +1,245 @@
> [...]
> +        TS_AUTH_KEY=YOUR_TAILSCALE_AUTHKEY
> +      '';
> +      default = null;
> +      example = "/run/secrets/tsidp";
> +    };
> +
> +    settings = mkOption {
> +      type = submodule {

Options can be defined in normal nested attrsets (notice how neither `services` nor `tsidp` needed to be submodules). Submodules are very useful when you need to wrap options in attrsets or lists (e.g. `type = attrsOf (submodule { ... })`), if you need freeform types, or in some rare cases where it's useful for the submodule to have it's own fixpoint (like `type = submodule ({ config, ... }: { ... })`). But in this case, none of those are needed. You can write these options like this:

```nix
settings = {
  hostName = mkOption {
    ...
  };
  port = mkOption {
    ...
  };
};
```
