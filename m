From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaookctl: 0-unstable-2026-07-16 -> 0-unstable-2026-08-14
Date: Mon, 24 Aug 2026 20:17:22 +0000
Message-ID: <554666.rc3847124763@nixpkgs.nixlore.dev>
In-Reply-To: <554666.rc3821162997@nixpkgs.nixlore.dev>
References: <554666@nixpkgs.nixlore.dev> <554666.rc3821162997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554666#discussion_r3847124763
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
> @@ -25,10 +27,25 @@ python3.pkgs.buildPythonApplication {
> [...]
> +      for _, name, _ in pkgutil.walk_packages(yaookctl.__path__, yaookctl.__name__ + '.'):
> +          if name.endswith('.__main__'):
> +              continue
> +          importlib.import_module(name)
> +    "
> +    runHook postCheck
> +  '';
> +

It doesn't have to be exhaustive, just a good smell test. This however is very cool
