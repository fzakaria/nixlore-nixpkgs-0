From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 19 Feb 2026 00:57:38 +0000
Message-ID: <461159.rc2825141908@nixpkgs.nixlore.dev>
In-Reply-To: <461159.rc2812833196@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev> <461159.rc2812833196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159#discussion_r2825141908
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,427 @@
> [...]
> +  mapAttrsToLines =
> +    f: attrs:
> +    lib.concatStringsSep "\n" (
> +      lib.mapAttrsToList f (
> +        lib.filterAttrs (_: value: value != null && value != { } && value != [ ]) attrs
> +      )
> +    );
> +  prefixWith = prefix: lines: builtins.replaceStrings [ "\n" ] [ ("\n" + prefix) ] lines;

Didn't know this was thing, thanks for the review!
