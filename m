From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Tue, 01 Sep 2026 21:17:41 +0000
Message-ID: <552696.rc3908523228@nixpkgs.nixlore.dev>
In-Reply-To: <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev> <552696.patch.53f141f0c029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#discussion_r3908523228
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -1,122 +1,127 @@
> [...]
>      requests
>      requests-ntlm
> -    setuptools
> -    urllib3
> -  ];
> +    requests-toolbelt
> +  ]
> +  ++ lib.optional includeRustBackend finalAttrs.passthru.dirsearch-native

Python actually supports `optional-dependencies` attribute for just that. And while you are adding those, please also add `db` entry too (can be calculated from `mysql` + `postgresql` to avoid duplication).
