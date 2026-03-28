From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Sat, 28 Mar 2026 08:16:21 +0000
Message-ID: <503451.rc3004486714@nixpkgs.nixlore.dev>
In-Reply-To: <503451.r4025222688@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.r4025222688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3004486714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix b/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r opt/bitwig-studio $out/libexec
> +    ln -s $out/libexec/bitwig-studio $out/bin/bitwig-studio
> +    cp -r usr/share $out

```suggestion
    mkdir -p $out/bin
    cp -r usr/share $out
    cp -r opt/bitwig-studio $out/libexec
    ln -s $out/{libexec/bitwig-studio,bin/bitwig-studio}
```

nitpick cleanup
