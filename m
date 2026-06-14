From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobby: init at 50.0.2
Date: Sun, 14 Jun 2026 16:03:18 +0000
Message-ID: <530420.rc3409829500@nixpkgs.nixlore.dev>
In-Reply-To: <530420.rc3409413990@nixpkgs.nixlore.dev>
References: <530420@nixpkgs.nixlore.dev> <530420.rc3409413990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530420#discussion_r3409829500
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bobby/package.nix b/pkgs/by-name/bo/bobby/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    libadwaita
> +    sqlite
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace Cargo.toml \
> +      --replace-fail ', features = ["bundled"]' ""
> +  '';

This is not necessary.
The application works either way.

rusqlite provides a feature flag to ship a vendored ("bundled), sqlite to avoid problems on distributions with outdated sqlite.

I don't think this is applies to NixOS,
several other package maintainers do this as well.

I added a comment :)
