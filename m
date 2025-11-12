From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrix: init at 2.5
Date: Wed, 12 Nov 2025 17:32:44 +0000
Message-ID: <446648.rc2519203968@nixpkgs.nixlore.dev>
In-Reply-To: <446648.patch.9f0128dc8370@nixpkgs.nixlore.dev>
References: <446648@nixpkgs.nixlore.dev> <446648.patch.9f0128dc8370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446648#discussion_r2519203968
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrix/package.nix b/pkgs/by-name/te/tetrix/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    mkdir -p $out/bin $out/share/man/man6
> +  '';
> +
> +  # Store scores in the XDG state dir
> +  makeFlags = [ "SCORE_FILE=.TetScores" ];
> +  postInstall = ''
> +    mkdir $out/libexec
> +    mv $out/bin/tetrix $out/libexec/tetrix

Couldn't you just install it into `libexec` directly by modifying the `postPatch` phase?
