From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 01 Oct 2026 22:56:48 +0000
Message-ID: <510072.rc4161333938@nixpkgs.nixlore.dev>
In-Reply-To: <510072.rc4160606143@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.rc4160606143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r4161333938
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

I removed them for now, to keep it simple. If upstream offer optional dependencies linked with the BuildStream entry-points, then I can adjust this.
