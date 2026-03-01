From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lirc: split outputs, and patch several FHS issues
Date: Sun, 01 Mar 2026 00:58:48 +0000
Message-ID: <493000.rc2868094320@nixpkgs.nixlore.dev>
In-Reply-To: <493000.patch.7eb24fdfdd98@nixpkgs.nixlore.dev>
References: <493000@nixpkgs.nixlore.dev> <493000.patch.7eb24fdfdd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493000#discussion_r2868094320
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ln -fs $out/${python3.sitePackages}/lirc-setup/lirc-setup $out/bin/lirc-setup
```
