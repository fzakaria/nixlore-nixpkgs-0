From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 19:28:40 +0000
Message-ID: <448889.rc2408134212@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2408134212
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,452 @@
> [...]
> +
> +    secrets = lib.mkOption {
> +      description = ''
> +        Attribute set of filesystem paths.
> +        The contents of the specified paths will be read at service start time and merged with the attributes provided in `settings`.
> +      '';
> +      default = { };
> +      type = with lib.types; nullOr (attrsOf path);

(please fix the formatting)

```suggestion
      type = with lib.types; nullOr (attrsOf (pathWith { inStore = false; absolute = true; }));
```
