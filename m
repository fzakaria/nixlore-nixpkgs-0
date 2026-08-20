From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaookctl: 0-unstable-2026-07-16 -> 0-unstable-2026-08-14
Date: Thu, 20 Aug 2026 11:38:03 +0000
Message-ID: <554666.rc3821162997@nixpkgs.nixlore.dev>
In-Reply-To: <554666.patch.f2dc39e56450@nixpkgs.nixlore.dev>
References: <554666@nixpkgs.nixlore.dev> <554666.patch.f2dc39e56450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554666#discussion_r3821162997
X-GitHub-Login: Lykos153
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

I decided against 

~~~nix

pythonImportsCheck = [
	"yaookctl"
	"yaookctl.cli"
	"yaookctl.cliutil"
	"yaookctl.completion"
	"yaookctl.data"
	"yaookctl.debugger"
	"yaookctl.galera"
	"yaookctl.logs"
	"yaookctl.lookups"
	"yaookctl.ovsdb"
	"yaookctl.status"
];
~~~

because that list would have to be kept in sync as well
