From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 1.8.2 -> 1.9.0
Date: Fri, 30 Jan 2026 18:04:03 +0000
Message-ID: <483412.rc2747394417@nixpkgs.nixlore.dev>
In-Reply-To: <483412.patch.7c08304f8ed8@nixpkgs.nixlore.dev>
References: <483412@nixpkgs.nixlore.dev> <483412.patch.7c08304f8ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483412#discussion_r2747394417
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -13,33 +12,28 @@
> [...]
> +  installPhase = ''
> +    make install-man MANDIR=$man/share/man
> +    make install-bin PREFIX=$out
> +    mkdir -p $out/etc/default
> +    cp earlyoom.default $out/etc/default/earlyoom
> +    mkdir -p $out/lib/systemd/system
> +    cp earlyoom.service $out/lib/systemd/system/
> +  '';

https://github.com/NixOS/nixpkgs/blob/0bd067ca39471cfec4ee11bd62cfbfe2f623e3ae/pkgs/README.md?plain=1#L775
```suggestion
  installPhase = ''
    runHook preInstall
  
    make install-man MANDIR=$man/share/man
    make install-bin PREFIX=$out
    mkdir -p $out/etc/default
    cp earlyoom.default $out/etc/default/earlyoom
    mkdir -p $out/lib/systemd/system
    cp earlyoom.service $out/lib/systemd/system/
    
    runHook postInstall
  '';
```

I feel like this `installPhase` shouldn't be needed, can this be done by changing `makeFlags`?
