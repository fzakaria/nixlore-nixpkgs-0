From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 15:24:05 +0000
Message-ID: <435514.rc2291409217@nixpkgs.nixlore.dev>
In-Reply-To: <435514.patch.f5afdf552d73@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.patch.f5afdf552d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291409217
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnstracer/package.nix b/pkgs/by-name/dn/dnstracer/package.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>      install -Dm755 -t $man/share/man/man8 dnstracer.8
>    '';
>  
> -  buildInputs = [ ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libresolv ];
> +  buildInputs = [ ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.libresolv ];

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.libresolv ];
```
