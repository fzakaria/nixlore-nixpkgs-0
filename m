From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: 0.7.5 -> 0.8.4
Date: Tue, 09 Jun 2026 23:55:56 +0000
Message-ID: <511744.rc3384569059@nixpkgs.nixlore.dev>
In-Reply-To: <511744.patch.580beb56477b@nixpkgs.nixlore.dev>
References: <511744@nixpkgs.nixlore.dev> <511744.patch.580beb56477b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511744#discussion_r3384569059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
> @@ -1,40 +1,62 @@
> [...]
>    ];
>  
> +  env.CGO_CFLAGS_ALLOW = "-fno-strict-overflow";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm 644 -t $out/etc/udev/rules.d $src/99-openlinkhub.rules

```suggestion
    install -Dm 644 -t $out/etc/udev/rules.d 99-openlinkhub.rules
```
otherwise patches would silently not apply
