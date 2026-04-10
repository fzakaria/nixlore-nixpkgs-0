From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Fri, 10 Apr 2026 21:13:47 +0000
Message-ID: <428742.rc3066772353@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3066772353
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,108 +1,200 @@
> [...]
> +    nodejs
> +    node-gyp
> +    pkg-config
> +    python3
> +    # desktop-notifications build doesn't pick up tsc from node_modules for some reason
> +    typescript
> +    zip
> +  ];

```suggestion
  ]
  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
```

I haven't tested on darwin, but just in case it works.
