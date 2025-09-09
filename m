From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shira: init at 1.7.1-unstable-2025-08-31
Date: Tue, 09 Sep 2025 18:56:59 +0000
Message-ID: <439052.rc2334491457@nixpkgs.nixlore.dev>
In-Reply-To: <439052.patch.0173b5c7aebc@nixpkgs.nixlore.dev>
References: <439052@nixpkgs.nixlore.dev> <439052.patch.0173b5c7aebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439052#discussion_r2334491457
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    requests-cache
> +    yt-dlp
> +    ytmusicapi
> +  ];
> +
> +  propagatedBuildInputs = [
> +    ffmpeg
> +  ];

```suggestion
	makeWrapperArgs = [
	  "--prefix PATH : ${
	    lib.makeBinPath [
	      ffmpeg
	    ]
	  }"
	];
```

Consider using `makeWrapperArgs` instead of `propagatedBuildInputs` to reduce clutter in `$PATH`.
