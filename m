From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 07 Apr 2026 09:08:25 +0000
Message-ID: <506150.rc3043972047@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3043939213@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3043939213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3043972047
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  deriv = stdenvNoCC.mkDerivation {
> +    inherit pname version;
> +
> +    src = fetchurl {
> +      url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${version}/${platformInfo.platform}/mpm";
> +      inherit (platformInfo) hash;
> +    };

It seems it can now work even without `finalAttrs` because I already have `finalPackage` binding where I can take the version from
