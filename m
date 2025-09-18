From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: remove runtime reliance on third party CDNs
Date: Thu, 18 Sep 2025 14:18:24 +0000
Message-ID: <443964.rc2359557774@nixpkgs.nixlore.dev>
In-Reply-To: <443964.patch.e841187b3f9a@nixpkgs.nixlore.dev>
References: <443964@nixpkgs.nixlore.dev> <443964.patch.e841187b3f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443964#discussion_r2359557774
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
> @@ -15,6 +16,44 @@
> [...]
> +      url = "https://fonts.gstatic.com/s/bebasneue/v2/JTUSjIg69CK48gW7PXoo9Wdhyzbi.woff2";
> +      hash = "sha256-WL2vM0gNANjH7sGw7jLp+T8m7PsF3vdVEES8j1zQ4vM=";
> +    };
> +    bebasNeueLatin = fetchurl {
> +      url = "https://fonts.gstatic.com/s/bebasneue/v2/JTUSjIg69CK48gW7PXoo9Wlhyw.woff2";
> +      hash = "sha256-2rcpDryQt+0waLKSG/UeAmIlrUjns5ixIyHQNtNApFg=";
> +    };
> +  };

This could probably be

```nix
lib.mapAttrs (url: hash: ....)
{
  "https://url/..." = "sha256-...";
}
```
