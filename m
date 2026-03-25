From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gather_v1/v2: initi gather [darwin-only]
Date: Wed, 25 Mar 2026 08:25:24 +0000
Message-ID: <503285.rc2986568803@nixpkgs.nixlore.dev>
In-Reply-To: <503285.patch.43441eb86153@nixpkgs.nixlore.dev>
References: <503285@nixpkgs.nixlore.dev> <503285.patch.43441eb86153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503285#discussion_r2986568803
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gatherv1/package.nix b/pkgs/by-name/ga/gatherv1/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  nativeBuildInputs = [ _7zz ];
> +
> +  sourceRoot = "Gather.app";
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    7zz x -sns- "$src"

Same as with the previous comment, it suppresses HFS/APFS data streams to honor upstream codesign.
