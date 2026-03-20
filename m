From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Fri, 20 Mar 2026 00:46:56 +0000
Message-ID: <491888.rc2963454458@nixpkgs.nixlore.dev>
In-Reply-To: <491888.rc2959608443@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev> <491888.rc2959608443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#discussion_r2963454458
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    keybinder3
> +
> +    mpv-unwrapped
> +    libdovi
> +    libdvdcss
> +    libunwind
> +  ]
> +  ++ mpv-unwrapped.buildInputs;

Removing this will result in:

```
[   +3 ms] Package libass was not found in the pkg-config search path.
[        ] Perhaps you should add the directory containing `libass.pc'
[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package 'libass', required by 'mpv', not found
[   +2 ms] Package libass was not found in the pkg-config search path.
[        ] Perhaps you should add the directory containing `libass.pc'
[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package 'libass', required by 'mpv', not found
[   +3 ms] Package libass was not found in the pkg-config search path.
[        ] Perhaps you should add the directory containing `libass.pc'
[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package 'libass', required by 'mpv', not found
[   +2 ms] Package libass was not found in the pkg-config search path.
[        ] Perhaps you should add the directory containing `libass.pc'
[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package 'libass', required by 'mpv', not found
```

though the resulting binary seems fine
