From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Fri, 27 Mar 2026 10:14:04 +0000
Message-ID: <495256.rc3000127313@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r3000127313
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,122 @@
> [...]
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Whether to open the firewall for the specified port.";
> +    };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.str;
> +      default = { };

would be cool to expose this option. i needed it in testing this module
```
settings = lib.mkOption {
  type = lib.types.submodule {
    freeformType = types.attrsOf types.str;
    options = {
      LISTEN_INADDR_ANY = mkOption {
        type = lib.types.bool;
        default = false;
        description = "Listen to any address";
      };
```
