From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sane-backends: avoid LD_LIBRARY_PATH fuckery
Date: Tue, 03 Nov 2026 15:21:22 +0000
Message-ID: <582714.rc4456673294@nixpkgs.nixlore.dev>
In-Reply-To: <582714.patch.76e1f3350cc9@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev> <582714.patch.76e1f3350cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714#discussion_r4456673294
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
> @@ -7,12 +7,6 @@
> [...]
>    installSanePath = path: ''
> -    if [ -e "${path}/lib/sane" ]; then
> -      find "${path}/lib/sane" -maxdepth 1 -not -type d | while read backend; do
> -        symlink "$backend" "$out/lib/sane/$(basename "$backend")"
> -      done
> -    fi
> -
>      if [ -e "${path}/etc/sane.d" ]; then

This whole thing can be simplified even more, but right now my big concern is LD_LIBRARY_PATH.
