From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsremote: init at 0-unstable-2025-07-07
Date: Sat, 26 Jul 2025 23:51:11 +0000
Message-ID: <428628.rc2233456551@nixpkgs.nixlore.dev>
In-Reply-To: <428628.rc2233224862@nixpkgs.nixlore.dev>
References: <428628@nixpkgs.nixlore.dev> <428628.rc2233224862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428628#discussion_r2233456551
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsremote/package.nix b/pkgs/by-name/ds/dsremote/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  hardeningDisable = [ "fortify" ];
> +
> +  postPatch = ''
> +    substituteInPlace dsremote.pro \
> +      --replace-fail "/usr/" "$out/" \
> +      --replace-fail "/etc/" "$out/etc/"

I guess that's the normal experience for packages that don't have modules. It doesn't make sense to add a module just for that.
It should be alright as it is. right?
