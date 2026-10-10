From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sat, 10 Oct 2026 12:13:40 +0000
Message-ID: <571418.rc4237569543@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4237569543
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +      ];
> +    })
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p $out/share/icons
> +    cp -R assets/app-icon/hicolor $out/share/icons/
> +  '';

i think you can include the docs:
```nix
    docdir=$out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
    install -d $docdir
```

(AI generated code)
