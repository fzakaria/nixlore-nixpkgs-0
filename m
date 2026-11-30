From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irori{,-unwrapped}: init at 1.5.0
Date: Mon, 30 Nov 2026 23:55:58 +0000
Message-ID: <595775.rc4747213083@nixpkgs.nixlore.dev>
In-Reply-To: <595775.patch.c2af774b4570@nixpkgs.nixlore.dev>
References: <595775@nixpkgs.nixlore.dev> <595775.patch.c2af774b4570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595775#discussion_r4747213083
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +
> +  cargoBuildFlags = [ "--package=irori" ] ++ lib.optionals withWebLogin [ "--package=irori-sign-in" ];
> +  cargoTestFlags = [ "--workspace" ] ++ lib.optionals (!withWebLogin) [ "--exclude=irori-sign-in" ];
> +
> +  checkType = "ci";
> +  dontWrapGApps = true;
> +
> +  versionCheckKeepEnvironment = [ "HOME" ];

nit: perhaps move this closer to the introduction of the hook?
