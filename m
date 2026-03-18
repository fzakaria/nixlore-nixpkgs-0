From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Wed, 18 Mar 2026 11:40:05 +0000
Message-ID: <470416.rc2952806240@nixpkgs.nixlore.dev>
In-Reply-To: <470416.patch.7203310af608@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.patch.7203310af608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2952806240
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/goupile/default.nix b/nixos/tests/web-apps/goupile/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +      };
> +
> +      # goupile tries to resolve it at runtime, resolve it instead of patching it out
> +      # as the dns resolution step serves a purpose, to force glibc to load NSS libraries
> +      # see server/goupile.cc and search for getaddrinfo or www.example.com
> +      networking.extraHosts = ''
> +        127.0.0.1 www.example.com
> +      '';

If this is useful / necessary for the normal use of the service then we'd probably want to include it in the nixos modules?
