From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmarm: init at 1.44
Date: Fri, 21 Aug 2026 04:50:56 +0000
Message-ID: <553383.rc3827346224@nixpkgs.nixlore.dev>
In-Reply-To: <553383.patch.50eba766e6e4@nixpkgs.nixlore.dev>
References: <553383@nixpkgs.nixlore.dev> <553383.patch.50eba766e6e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553383#discussion_r3827346224
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasmarm/package.nix b/pkgs/by-name/fa/fasmarm/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    install -Dm755 fasmarm $out/bin/fasmarm
> +
> +    mkdir -p $out/share/fasmarm
> +    if [ -d INCLUDE ]; then
> +      cp -r INCLUDE $out/share/fasmarm/include
> +    elif [ -d include ]; then
> +      cp -r include $out/share/fasmarm/include
> +    fi

```suggestion
    mkdir -p $doc/share/doc/fasmarm
    # Both licenses require reproducing their notices with binary distributions.
    install -Dm644 license.txt $doc/share/doc/fasmarm/LICENSE.fasm
    sed -n '1,34p' source/armv8.inc > $doc/share/doc/fasmarm/LICENSE.fasmarm
    install -Dm644 ReadMe.txt $doc/share/doc/fasmarm/README

    mkdir -p $out/share/fasmarm
    cp -r include $out/share/fasmarm
```
