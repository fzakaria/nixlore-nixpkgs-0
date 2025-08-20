From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Wed, 20 Aug 2025 19:07:30 +0000
Message-ID: <435249.rc2289047870@nixpkgs.nixlore.dev>
In-Reply-To: <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.patch.5a64c8630bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2289047870
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -14,29 +16,47 @@
> [...]
>    ]
>    ++ lib.optionals (!embedSamurai) [ samurai ]
> -  ++ lib.optionals buildDocs [
> -    (python3.withPackages (ps: [ ps.pyyaml ]))
> -    scdoc
> -  ];
> +  ++ lib.optionals buildDocs [ scdoc ]
> +  ++ lib.optionals stdenv.targetPlatform.isDarwin [ apple-sdk ];

`apple-sdk` is in darwin stdenv

```suggestion
  ++ lib.optionals buildDocs [ scdoc ];
```
