From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 16 Feb 2026 14:58:13 +0000
Message-ID: <461159.rc2812834401@nixpkgs.nixlore.dev>
In-Reply-To: <461159.patch.3b5885212231@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev> <461159.patch.3b5885212231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159#discussion_r2812834401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,427 @@
> [...]
> +      #   }
> +      set = mapAttrsToLines (subname: subvalue: ''
> +        ${name} ${subname} {
> +          ${prefixWith "  " (mapAttrsToLines parseAttr subvalue)}
> +        }
> +      '') value;
> +    }
> +    .${builtins.typeOf value};

We should add a throw here to not get a syntax error if the type is missing
