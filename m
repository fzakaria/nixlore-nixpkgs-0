From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zzz: init at 0.2.0
Date: Wed, 12 Nov 2025 11:22:13 +0000
Message-ID: <460833.rc2517925511@nixpkgs.nixlore.dev>
In-Reply-To: <460833.rc2517457555@nixpkgs.nixlore.dev>
References: <460833@nixpkgs.nixlore.dev> <460833.rc2517457555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460833#discussion_r2517925511
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zz/zzz/package.nix b/pkgs/by-name/zz/zzz/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "zzz";
> +    rev = "v${version}";
> +    sha256 = "sha256-gm/fzhgGM2kns051PKY223uesctvMj9LmLc4btUsTt8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace zzz.c --replace-fail \
> +      'setenv("PATH", "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin", 1);' 'setenv("PATH", "/run/wrappers/bin:/run/current-system/sw/bin", 1);'

hopefully this value is never needed or used, only there as an absolute fallback 

if you use `zzz` from `nixpkgs` hopefully you are generating your `/etc/zzz.d/*` scripts with `nix` and generating your `PATH` that way
