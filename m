From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] webcamize: init at 2.0.1
Date: Tue, 10 Mar 2026 16:17:29 +0000
Message-ID: <466081.rc2912916519@nixpkgs.nixlore.dev>
In-Reply-To: <466081.rc2837451680@nixpkgs.nixlore.dev>
References: <466081@nixpkgs.nixlore.dev> <466081.rc2837451680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081#discussion_r2912916519
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [
> +    ffmpeg
> +    libgphoto2
> +    kmod
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

It's not set by default.
`makeFlags = [ "PREFIX=$(out)" ]` is required — without it, the Makefile installs to `/usr/local/bin` and the build fails with install: `cannot create directory '/usr': Permission denied`.
The Makefile uses PREFIX (uppercase) which is not automatically set by stdenv.
