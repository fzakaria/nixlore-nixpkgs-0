From: "mvitale1989" <mvitale1989@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sun, 17 May 2026 08:38:31 +0000
Message-ID: <521006.rc3254299867@nixpkgs.nixlore.dev>
In-Reply-To: <521006.rc3253700011@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.rc3253700011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3254299867
X-GitHub-Login: mvitale1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netplan/package.nix b/pkgs/by-name/ne/netplan/package.nix
> @@ -9,66 +9,89 @@
> [...]
> +      pyyaml
> +      netifaces
> +      dbus-python
> +      rich
> +      pyflakes
> +      pycodestyle
> +      pytest
> +      coverage

The package doesn't run checks on the upstream code, I had added them because I didn't find a way to tell Meson not to require them even during build.
Now I'm patching the upstream `meson_options.txt` to do that, so I removed these dependencies altogether
