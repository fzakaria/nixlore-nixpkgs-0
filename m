From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Tue, 11 Nov 2025 16:30:25 +0000
Message-ID: <455928.rc2514895307@nixpkgs.nixlore.dev>
In-Reply-To: <455928.patch.c1ba4d6b4d4d@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev> <455928.patch.c1ba4d6b4d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#discussion_r2514895307
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
> @@ -1,59 +1,5 @@
> [...]
> -    changelog = "https://github.com/louislam/uptime-kuma/releases/tag/${version}";
> -    license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ julienmalka ];
> -    # FileNotFoundError: [Errno 2] No such file or directory: 'xcrun'
> -    broken = stdenv.hostPlatform.isDarwin;
> -  };
> -}
> +lib.warnOnInstantiate "pkgs.uptime-kuma will be upgraded to 2.x.x in NixOS 26.05, which might require manual intervention. To upgrade now, set `services.uptime-kuma.package` to `pkgs.uptime-kuma_2` instead, or to `pkgs.uptime-kuma_1` to dismiss this warning. See the upgrade guide at https://github.com/louislam/uptime-kuma/wiki/Migration-From-v1-To-v2" uptime-kuma_1

Usually this should go into `pkgs/top-level/aliases.nix` instead.
