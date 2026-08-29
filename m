From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Sat, 29 Aug 2026 01:53:09 +0000
Message-ID: <488785.rc3885114759@nixpkgs.nixlore.dev>
In-Reply-To: <488785.rc3883823191@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev> <488785.rc3883823191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#discussion_r3885114759
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "-X github.com/SurgeDM/Surge/cmd.Version=${finalAttrs.version}"
> +  ];
> +
> +  postInstall =
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        mv $out/bin/Surge $out/bin/surge.tmp
> +        mv $out/bin/surge.tmp $out/bin/surge

On macOS that didn't work. https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/33111895418/job/98656642569#step:6:860

The filesystem is case insensitive.
