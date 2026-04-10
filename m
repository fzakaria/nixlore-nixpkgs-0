From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 10 Apr 2026 20:52:12 +0000
Message-ID: <506150.rc3066690306@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3062895956@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3062895956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3066690306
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

I see. Could you please help me see the recursion in this case? I'm having a hard time seeing recursive relationships between things here. 

At the moment, I can only see one-way functional relationship of the form: version string -> unwrapped derivation -> wrapped derivation.

Another part of it is that I don't need the attributes which are truly final, i.e., unknown when passing the arguments to `mkDerivation`.
