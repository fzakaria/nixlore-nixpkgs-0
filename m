From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lirc: split outputs, and patch several FHS issues
Date: Sun, 01 Mar 2026 14:53:10 +0000
Message-ID: <493000.rc2869184295@nixpkgs.nixlore.dev>
In-Reply-To: <493000.rc2868094320@nixpkgs.nixlore.dev>
References: <493000@nixpkgs.nixlore.dev> <493000.rc2868094320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493000#discussion_r2869184295
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lirc/package.nix b/pkgs/by-name/li/lirc/package.nix
> @@ -112,6 +109,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
> +  postFixup = ''
> +    moveToOutput "${python3.sitePackages}" "$out"
> +    # $out/bin/lirc-setup is symlinked to $lib/''${python3.sitePackages}, so it
> +    # has to be fixed due to the above.
> +    rm $out/bin/lirc-setup
> +    ln -s $out/${python3.sitePackages}/lirc-setup/lirc-setup $out/bin/lirc-setup

Thanks for the suggestion @SuperSandro2000 , but I was sort of thinking about doing that, and I decided that an explicit `rm` (and not `rm -f`) is better because this way it'll be easy to detect that the file is not present - in case in the future upstream will stop distributing it. What do you think?
