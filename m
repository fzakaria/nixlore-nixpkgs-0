From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: 0.11 -> 0.12.2
Date: Wed, 12 Aug 2026 09:21:28 +0000
Message-ID: <545221.rc3765134797@nixpkgs.nixlore.dev>
In-Reply-To: <545221.patch.066568cb8719@nixpkgs.nixlore.dev>
References: <545221@nixpkgs.nixlore.dev> <545221.patch.066568cb8719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545221#discussion_r3765134797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
> @@ -2,63 +2,59 @@
> [...]
> -    pygobject3
> -  ];
> +  pythonPath = [ python3Packages.dbus-fast ];
>  
> -  # The upstream unit both assumes the install location, and tries to run in a virtualenv
> +  # The upstream unit assumes the /opt/throttled venv install location
>    postPatch = ''
>      sed -e 's|ExecStart=.*|ExecStart=${placeholder "out"}/bin/throttled.py|' -i systemd/throttled.service

Can we also use subsituteInPlace here?
