From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix overrideAttrs not behaving as expected
Date: Thu, 29 Jan 2026 18:01:22 +0000
Message-ID: <459488.rc2742863956@nixpkgs.nixlore.dev>
In-Reply-To: <459488.rc2729685914@nixpkgs.nixlore.dev>
References: <459488@nixpkgs.nixlore.dev> <459488.rc2729685914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459488#discussion_r2742863956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -29,7 +29,16 @@
> [...]
> +  # Do not break overrideAttrs on this package
> +  inherit
> +    (bluez-headers.overrideAttrs (_: {
> +      inherit (finalAttrs) version;
> +      __intentionallyOverridingVersion = true;
> +    }))
> +    src
> +    ;

blue-headers uses finalAttrs.version [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bl/bluez-headers/package.nix#L19) and before this change you needed to do the following to override src to get eg: 5.84 when we had 5.83:

```nix
package = pkgs.bluez5-experimental.overrideAttrs (oldAttrs: let
  version = assert lib.assertMsg (oldAttrs.version == "5.83") "Remove bluez override"; "5.84";
in {
  inherit version;

  # TODO: simplify when https://github.com/NixOS/nixpkgs/pull/459488 or https://github.com/NixOS/nixpkgs/pull/459487 is merged
  src = pkgs.bluez-headers.src.overrideAttrs (_: {
    inherit version;
    outputHash = "sha256-EIUi2QnSIFgTmb/sk9qrYgNVOc7vPdo+eZcHhcY70kw=";
  });
});
```
