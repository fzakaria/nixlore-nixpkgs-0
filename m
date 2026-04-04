From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sat, 04 Apr 2026 04:48:56 +0000
Message-ID: <506150.rc3035129433@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3035129433
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  {
> +    pname = "mpm";
> +    version = "2026.3";
> +
> +    src = fetchurl {
> +      url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${finalAttrs.version}/${platformInfo.platform}/mpm";
> +      sha256 = platformInfo.hash;
> +    };

```suggestion
  src = fetchurl (
    let
      sources = {
        "aarch64-darwin" = {
          url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${finalAttrs.version}/maca64/mpm";
          hash = "sha256-ESqG7cmVvWfilKN/pM/f6bxPv5Vs8wJ5p2Ne8DD4dI8=";
        };

        "x86_64-linux" = {
          url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${finalAttrs.version}/glnxa64/mpm";
          hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
        };
      };
    in
    sources."${stdenv.hostPlatform.system}"
  );
```

You can try something like this.
