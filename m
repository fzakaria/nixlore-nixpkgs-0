From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: 1.4.0 -> 1.5.0
Date: Thu, 30 Oct 2025 08:10:38 +0000
Message-ID: <450209.rc2476777337@nixpkgs.nixlore.dev>
In-Reply-To: <450209.patch.ee99e0688fdb@nixpkgs.nixlore.dev>
References: <450209@nixpkgs.nixlore.dev> <450209.patch.ee99e0688fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450209#discussion_r2476777337
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
> @@ -39,14 +39,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    };
>  
>    postPatch = ''
>      # The `packageManager` attribute matches the version _exactly_, which makes
>      # the build fail if it doesn't match exactly.
>      substituteInPlace package.json \
> -      --replace-fail '"packageManager": "pnpm@10.11.0"' '"packageManager": "pnpm"'
> +      --replace-fail '"packageManager": "pnpm@10.15.1"' '"packageManager": "pnpm"'

**suggestion (non-blocking)**:

How about just removing this field to re-enable the `updateScript`?

For example:

https://github.com/NixOS/nixpkgs/blob/d03f6e8ae73c291f8088abf52ae378c448a2cce3/pkgs/by-name/wr/wrangler/package.nix#L39-L42

https://github.com/NixOS/nixpkgs/blob/d03f6e8ae73c291f8088abf52ae378c448a2cce3/pkgs/by-name/vo/voicevox/package.nix#L43-L44
