From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Wed, 02 Sep 2026 12:59:07 +0000
Message-ID: <552696.rc3914324028@nixpkgs.nixlore.dev>
In-Reply-To: <552696.rc3908532890@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev> <552696.rc3908532890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#discussion_r3914324028
X-GitHub-Login: quantenzitrone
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

its kind of a workaround for the formatted placing semicolons on the same line as the binding https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#bindings-semicolon-placement
it produces cleaner diffs when more optional dependency groups are removed or added
e.g. for multi line inherit it was decided to put the semicolon on a new line https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#inherit

but you're right, i shouldn't use those weird workaround in nixpkgs code
