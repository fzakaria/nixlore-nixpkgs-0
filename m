From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Mon, 05 Oct 2026 17:07:10 +0000
Message-ID: <509379.rc4186657563@nixpkgs.nixlore.dev>
In-Reply-To: <509379.rc3779620819@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.rc3779620819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r4186657563
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005170710.adB2YJoGJlDqJik6TwlNTHCu58llmu8FK_7IJGeqDfM@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "--enable-fast"
> +  ];
> +
> +  meta = {
> +    description = "Reference implementation of the open-source tape filesystem standard ltfs";
> +    homepage = "https://github.com/LinearTapeFileSystem/ltfs";
> +    license = lib.licenses.bsd3;
> +    platforms = with lib.platforms; linux ++ darwin ++ freebsd ++ netbsd;

Either way, the `with lib.platforms;` is a bad idea since `darwin` is actually an attribute of `pkgs`, so adding `darwin` to the arg list would break this line of code
