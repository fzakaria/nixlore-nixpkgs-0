From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: Remove libsodium and libz transistive dependencies from bitcoin
Date: Tue, 30 Dec 2025 16:07:16 +0000
Message-ID: <474827.rc2653316693@nixpkgs.nixlore.dev>
In-Reply-To: <474827.patch.4a7e14bf8516@nixpkgs.nixlore.dev>
References: <474827@nixpkgs.nixlore.dev> <474827.patch.4a7e14bf8516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474827#discussion_r2653316693
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeromq/package.nix b/pkgs/by-name/ze/zeromq/package.nix
> @@ -61,13 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
>      xmlto
>    ];
>  
> -  buildInputs = [ libsodium ];
> +  buildInputs = lib.optional withLibsodium libsodium;

`optional` is nasty, i very much prefer `optionals`

```suggestion
  buildInputs = lib.optionals withLibsodium [ libsodium ];
```
