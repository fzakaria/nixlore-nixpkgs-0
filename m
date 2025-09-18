From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Thu, 18 Sep 2025 17:03:48 +0000
Message-ID: <433755.rc2360334071@nixpkgs.nixlore.dev>
In-Reply-To: <433755.rc2359069648@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev> <433755.rc2359069648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#discussion_r2360334071
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  propagatedUserEnvPkgs = [
> +    yt-dlp
> +    mpv
> +    fzf
> +    chafa
> +  ];

The other way of doing this is to maintain a patch against the software that rewrites the various bare calls into ones to the specific binary in the Nix store. 

Like this (in C, but you get the idea)

https://github.com/NixOS/nixpkgs/blob/f4b140d5b253f5e2a1ff4e5506edbf8267724bde/pkgs/os-specific/linux/udisks/fix-paths.patch#L34-L35

The paths are then filled out with `replaceVars`:

https://github.com/NixOS/nixpkgs/blob/f4b140d5b253f5e2a1ff4e5506edbf8267724bde/pkgs/os-specific/linux/udisks/2-default.nix#L60-L67

No opinion on whether it's better to provide them with a wrapper script or with this approach. Both are fine in my book. If there's one place in the code where they are made use of, the patch approach can be cleaner.
