From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 01 Oct 2026 21:47:43 +0000
Message-ID: <510072.rc4160835439@nixpkgs.nixlore.dev>
In-Reply-To: <510072.rc4160606143@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.rc4160606143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r4160835439
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  dependencies =
> +    lib.optionals withDeb [ arpy ]
> +    ++ lib.optionals (withCargo2 || withGit) [ dulwich ]
> +    ++ lib.optionals withCargo2 [ tomlkit ]
> +    ++ lib.optionals withHttpfetcher [ requests ]
> +    ++ lib.optionals withPypi [ packaging ];

It's mostly so people can customize the closure. The plugins allow for optional dependencies, but it doesn't actually affect the plugins themselves on an individual level, they'll just fail with an `ImportError`. I would like in the future for the plugins to be linked to their core dependencies, which is why I added these options in, to future-proof, but I suppose I can add them back in the future if the need arises.
