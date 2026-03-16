From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fantasque-sans-mono: use installFonts hook
Date: Mon, 16 Mar 2026 23:43:55 +0000
Message-ID: <500553.rc2943588901@nixpkgs.nixlore.dev>
In-Reply-To: <500553.patch.2a9a21b9e128@nixpkgs.nixlore.dev>
References: <500553@nixpkgs.nixlore.dev> <500553.patch.2a9a21b9e128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500553#discussion_r2943588901
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fantasque-sans-mono/package.nix b/pkgs/by-name/fa/fantasque-sans-mono/package.nix
> @@ -2,23 +2,31 @@
> [...]
> +  nativeBuildInputs = [ installFonts ];
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    install -Dm644 OTF/*.otf -t $out/share/fonts/opentype
> -    install -Dm644 README.md -t $out/share/doc/${pname}-${version}
> +    install -m644 -Dt $doc/${finalAttrs.pname}-${finalAttrs.version} {*.md,*.txt}

```suggestion
    install -m644 -Dt $doc/share/doc/${finalAttrs.pname}-${finalAttrs.version} {*.md,*.txt}
```
So it follows 
```
result
└── share
    ├── doc
    │   └── fantasque-sans-mono-1.8.0
    │       └── README.md
```
maybe?
