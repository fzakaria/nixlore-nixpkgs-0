From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-authenticator: init at 1.0.0
Date: Fri, 01 Aug 2025 02:10:59 +0000
Message-ID: <429909.rc2246732720@nixpkgs.nixlore.dev>
In-Reply-To: <429909.patch.88ec70018bd1@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev> <429909.patch.88ec70018bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909#discussion_r2246732720
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share}
> +    cp usr/bin/proton-authenticator $out/bin
> +    cp -r usr/share/ $out/share

```suggestion
    install -Dm755 usr/bin/proton-authenticator $out/bin/${finalAttrs.meta.mainProgram}
    cp -r usr/share $out
```
