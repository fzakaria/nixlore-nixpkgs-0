From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] katifetch: init at 13.1
Date: Sun, 08 Mar 2026 17:16:38 +0000
Message-ID: <497735.rc2902143442@nixpkgs.nixlore.dev>
In-Reply-To: <497735.patch.5b5e284d7d55@nixpkgs.nixlore.dev>
References: <497735@nixpkgs.nixlore.dev> <497735.patch.5b5e284d7d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497735#discussion_r2902143442
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katifetch/package.nix b/pkgs/by-name/ka/katifetch/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  buildInputs = [ coreutils ];
> +  propagatedBuildInputs = [ bash pciutils ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp katifetch.sh $out/bin/katifetch
> +    chmod +x $out/bin/katifetch

```suggestion
    install -Dm755 katifetch.sh $out/bin/katifetch
```
