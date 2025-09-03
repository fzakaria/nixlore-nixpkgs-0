From: "geodic" <geodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.230
Date: Wed, 03 Sep 2025 19:10:31 +0000
Message-ID: <439818.rc2319939149@nixpkgs.nixlore.dev>
In-Reply-To: <439818.patch.887d9c898175@nixpkgs.nixlore.dev>
References: <439818@nixpkgs.nixlore.dev> <439818.patch.887d9c898175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439818#discussion_r2319939149
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +  version = "1.0.227";
> +
> +  src = fetchFromGitHub {
> +    owner = "Eugeny";
> +    repo = "tabby";
> +    tag = "v${version}";
> +    hash = "sha256-M9i8q6cDT6XqIFG0G+kkXMlxlEmAsGPZv01/7/q89cw=";
> +    leaveDotGit = true;

`leaveDotGit` is bad as the hash [constantly changes](https://github.com/NixOS/nixpkgs/issues/8567) due to new commits, etc. The ideal solution to fix this would be to patch the code running git in the first place. After a little searching, it looks like the offending code is right [here](https://github.com/Eugeny/tabby/blob/61f02d1f851971df043f28677a4b37a4bc7f6871/scripts/vars.mjs#L13). I presume you can use something like `substituteInPlace` to hardcode the version.
