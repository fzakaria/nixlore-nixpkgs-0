From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Sat, 29 Nov 2025 11:07:30 +0000
Message-ID: <455933.rc2572957360@nixpkgs.nixlore.dev>
In-Reply-To: <455933.patch.de6b516d5b47@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev> <455933.patch.de6b516d5b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933#discussion_r2572957360
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -5,33 +5,46 @@
> [...]
> +    pandoc
> +    python3
> +    unixtools.column
> +  ];
>  
>    dontConfigure = true;
>    dontBuild = true;
> +  patchPhase = "patchShebangs .";

1. Don't override `patchPhase`.
2. If you are really going to override phase, please add `runHook pre...` and `runHook post...`
3. Don't be a one-liner
4. Don't just patch the world. Some scripts need the interpreter on host and some need on build. Specify them.
