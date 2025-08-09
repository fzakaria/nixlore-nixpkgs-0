From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huenicorn: init at 1.0.11
Date: Sat, 09 Aug 2025 08:32:34 +0000
Message-ID: <432136.rc2264604717@nixpkgs.nixlore.dev>
In-Reply-To: <432136.patch.934f49dc19be@nixpkgs.nixlore.dev>
References: <432136@nixpkgs.nixlore.dev> <432136.patch.934f49dc19be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432136#discussion_r2264604717
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huenicorn/package.nix b/pkgs/by-name/hu/huenicorn/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    libselinux
> +    libsepol
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 huenicorn $out/bin/huenicorn

Actually, this could be a cleaner way:

```suggestion
    install -Dm755 huenicorn --target-directory=$out/bin
```

Sorry about the nitpick.
