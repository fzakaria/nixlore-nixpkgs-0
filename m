From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 13:11:24 +0000
Message-ID: <506150.rc3069501312@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3069501312
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +          in
> +          finalAttrs.passthru.supportedPlatforms.${system}
> +            or (throw "Platform ${system} is not supported by mpm");
> +      in
> +      fetchurl {
> +        url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/$finalAttrs.{version}/${source.mathworks_platform}/mpm";
> +        inherit (source) hash;
> +      };

Referenced `finalAttrs` in `fetchurl`
