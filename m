From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 05 Apr 2026 21:03:28 +0000
Message-ID: <506150.rc3037353397@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3037328205@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3037328205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3037353397
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    };
> +    x86_64-linux = {
> +      platform = "glnxa64";
> +      hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
> +    };
> +  };
> +
> +  platformInfo = sources.${stdenv.hostPlatform.system};

```suggestion
  platformInfo =
    {
      "aarch64-darwin" = {
        platform = "maca64";
        hash = "sha256-ESqG7cmVvWfilKN/pM/f6bxPv5Vs8wJ5p2Ne8DD4dI8=";
      };
      "x86_64-linux" = {
        platform = "glnxa64";
        hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
      };
    }
    .${stdenv.hostPlatform.system};
```

Let's try this instead.
