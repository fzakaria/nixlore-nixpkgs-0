From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Thu, 26 Feb 2026 01:40:26 +0000
Message-ID: <482695.rc2856410675@nixpkgs.nixlore.dev>
In-Reply-To: <482695.patch.6dcb33849f8f@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.patch.6dcb33849f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2856410675
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +    disabled = lua54Packages.luaOlder "5.1" || lua54Packages.luaAtLeast "5.5";
> +    propagatedBuildInputs = with lua54Packages; [
> +      bit32
> +      std-normalize
> +      libxcrypt
> +    ];
> +    meta.broken = disabled;
> +  });

The idea is that this would be updated in the actual luapackage set first so we don't inline separate version derivations all over the repo. This has been a common thing people have worked hard to get out of nixpkgs.
