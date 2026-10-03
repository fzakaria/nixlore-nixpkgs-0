From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] piper-tts: move to python3Packages
Date: Sat, 03 Oct 2026 21:25:13 +0000
Message-ID: <568982.rc4174932504@nixpkgs.nixlore.dev>
In-Reply-To: <568982.patch.914a6cf8db7d@nixpkgs.nixlore.dev>
References: <568982@nixpkgs.nixlore.dev> <568982.patch.914a6cf8db7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568982#discussion_r4174932504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piper-tts/default.nix b/pkgs/development/python-modules/piper-tts/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +  };
> +
> +  postInstall = ''
> +    ln -s ${espeak-ng'}/share/espeak-ng-data $out/${python.sitePackages}/piper/
> +
> +    # imported as piper.train.vits.monotonic_align.monotonic_align.core,
> +    # see build_monotonic_align.sh
> +    install -Dm755 -t $out/${python.sitePackages}/piper/train/vits/monotonic_align/monotonic_align \

What happened to 

```
rm -v src/piper/train/vits/monotonic_align/{Makefile,setup.py,core.c,core.pyx}
```
?
