From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkchromecast: 2022-10-31 -> 0.3.8.1-unstable-2025-06-01, to by-name, clean-up
Date: Wed, 17 Sep 2025 23:11:53 +0000
Message-ID: <439377.rc2356975272@nixpkgs.nixlore.dev>
In-Reply-To: <439377.patch.417307d0539c@nixpkgs.nixlore.dev>
References: <439377@nixpkgs.nixlore.dev> <439377.patch.417307d0539c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439377#discussion_r2356975272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkchromecast/package.nix b/pkgs/by-name/mk/mkchromecast/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    python3Packages.psutil
> +    python3Packages.mutagen
> +    python3Packages.flask
> +    python3Packages.netifaces
> +    python3Packages.requests
> +  ]
> +  ++ lib.optionals enablePyqt [ python3Packages.pyqt5 ]
> +  ++ lib.optionals enableSonos [ python3Packages.soco ];

```suggestion
  dependencies = with python3Packages; [
    pychromecast
    psutil
    mutagen
    flask
    netifaces
    requests
  ]
  ++ lib.optionals enablePyqt [ python3Packages.pyqt5 ]
  ++ lib.optionals enableSonos [ python3Packages.soco ];
```
