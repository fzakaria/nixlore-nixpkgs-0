From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gearboy: init at 3.8.2
Date: Sat, 11 Apr 2026 15:20:39 +0000
Message-ID: <508995.rc3068203273@nixpkgs.nixlore.dev>
In-Reply-To: <508995.patch.9935cd2442bf@nixpkgs.nixlore.dev>
References: <508995@nixpkgs.nixlore.dev> <508995.patch.9935cd2442bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508995#discussion_r3068203273
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gearboy/package.nix b/pkgs/by-name/ge/gearboy/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,opt/gearboy}
> +    install -Dm755 platforms/linux/gearboy $out/bin/gearboy
> +    install -Dm644 platforms/shared/gamecontrollerdb.txt -t $out/opt/gearboy

```suggestion
    install -Dm755 platforms/linux/gearboy -t $out/bin
    install -Dm644 platforms/shared/gamecontrollerdb.txt -t $out/opt/gearboy
```
