From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 09 Nov 2025 18:33:08 +0000
Message-ID: <459868.rc2508241210@nixpkgs.nixlore.dev>
In-Reply-To: <459868.rc2507597231@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.rc2507597231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2508241210
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  makeWrapperArgs = [
> +    "--chdir"
> +    "${placeholder "out"}/lib/baballonia"
> +  ];
> +
> +  postUnpack = ''
> +    cp ${internal} $sourceRoot/src/Baballonia.Desktop/_internal.zip

Personally i dont really see the need to link instead of copy here since this is just for building and the final package *shouldnt* include this zip folder so it wouldnt contribute to size, unless i misunderstand how `postUnpack` works.
