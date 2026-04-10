From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 10 Apr 2026 08:58:24 +0000
Message-ID: <506150.rc3063213713@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3062895956@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3062895956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3063213713
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +        };
> +        "x86_64-linux" = {
> +          mathworks_platform = "glnxa64";
> +          hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
> +        };
> +      };
> +    in
> +    stdenvNoCC.mkDerivation {

Are you sure it is necessary?  It would be only used to get the version, so the pattern might be replaced with just a single binding with the version string:

https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3050199788


Another advantage is that this binding is reused in buildFHSEnv
