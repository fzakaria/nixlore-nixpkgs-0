From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Mon, 01 Dec 2025 08:06:05 +0000
Message-ID: <455933.rc2576037172@nixpkgs.nixlore.dev>
In-Reply-To: <455933.rc2572957360@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev> <455933.rc2572957360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933#discussion_r2576037172
X-GitHub-Login: iofq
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

Moved to postPatch and split out build vs. host patches. Those that run both during build and runtime were patched as host
