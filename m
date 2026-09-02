From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Wed, 02 Sep 2026 11:45:00 +0000
Message-ID: <552696.rc3913715536@nixpkgs.nixlore.dev>
In-Reply-To: <552696.rc3908532890@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev> <552696.rc3908532890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#discussion_r3913715536
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -1,122 +1,127 @@
> [...]
> -    urllib3
> -  ];
> +    requests-toolbelt
> +  ]
> +  ++ lib.optional includeRustBackend finalAttrs.passthru.dirsearch-native
> +  ++ lib.optional includeMysqlBackend mysql-connector-python
> +  ++ lib.optional includePostgresqlBackend psycopg
> +  ++ [ ];

I see. Not sure why it's important to put it there though. Can you please elaborate? (I'm asking because I don't think this is consistent with the majority of the code in this tree, and also slightly confusing.)
