From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: darwin support
Date: Sun, 24 Aug 2025 10:15:53 +0000
Message-ID: <436418.rc2296600976@nixpkgs.nixlore.dev>
In-Reply-To: <436418.patch.b6ad8f074f5c@nixpkgs.nixlore.dev>
References: <436418@nixpkgs.nixlore.dev> <436418.patch.b6ad8f074f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436418#discussion_r2296600976
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
> @@ -31,8 +31,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      qt6.qtbase
>      qt6.qtsvg
> -    qt6.qtwayland
> -  ];
> +  ] ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
    qt6.qtwayland
  ];
```
