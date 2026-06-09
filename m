From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: 0.7.5 -> 0.8.4
Date: Tue, 09 Jun 2026 23:56:05 +0000
Message-ID: <511744.rc3384569596@nixpkgs.nixlore.dev>
In-Reply-To: <511744.patch.580beb56477b@nixpkgs.nixlore.dev>
References: <511744@nixpkgs.nixlore.dev> <511744.patch.580beb56477b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511744#discussion_r3384569596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
> @@ -1,40 +1,62 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm 644 -t $out/etc/udev/rules.d $src/99-openlinkhub.rules
> +    install -Dm 755 -t $out/bin $GOPATH/bin/OpenLinkHub
> +
> +    mkdir -p $out/opt/OpenLinkHub
> +    cp -r $src/{database,static,web} $out/opt/OpenLinkHub

```suggestion
    cp -r {database,static,web} $out/opt/OpenLinkHub
```
